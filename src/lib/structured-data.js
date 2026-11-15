import { company } from "@/data/company";
import { services } from "@/data/services";
import { siteConfig } from "@/data/seo";

export function getOrganizationSchema() {
  return {
    "@context": "https://schema.org",
    "@type": "LocalBusiness",
    "@id": `${siteConfig.url}/#organization`,
    additionalType: "https://schema.org/MetalFabricator",
    name: company.name,
    alternateName: "Orion Metal Industries Melbourne",
    description: company.description,
    url: siteConfig.url,
    hasMap: company.googleBusinessUrl,
    telephone: company.phone,
    email: company.email,
    currenciesAccepted: "AUD",
    availableLanguage: "en-AU",
    image: [
      `${siteConfig.url}/images/company/orion-logo.png`,
      `${siteConfig.url}/images/services/cnc-laser-cutting-machine.jpeg`,
      `${siteConfig.url}/images/company/outlook1.png`,
    ],
    logo: {
      "@type": "ImageObject",
      url: `${siteConfig.url}/images/company/orion-logo.png`,
      width: 1200,
      height: 573,
    },
    address: {
      "@type": "PostalAddress",
      streetAddress: company.address.street,
      addressLocality: company.address.suburb,
      addressRegion: "VIC",
      postalCode: company.address.postcode,
      addressCountry: "AU",
    },
    geo: {
      "@type": "GeoCoordinates",
      latitude: company.location.lat,
      longitude: company.location.lng,
    },
    areaServed: [
      { "@type": "Country", name: "Australia" },
      { "@type": "State", name: "Victoria" },
      { "@type": "City", name: "Melbourne" },
      { "@type": "City", name: "Moorabbin" },
      { "@type": "City", name: "Cheltenham" },
      { "@type": "City", name: "Dandenong" },
      { "@type": "City", name: "Clayton" },
      { "@type": "City", name: "Carrum Downs" },
      { "@type": "City", name: "Springvale" },
      { "@type": "City", name: "Keysborough" },
      { "@type": "City", name: "Braeside" },
    ],
    sameAs: [
      company.googleBusinessUrl,
      company.social?.instagram,
      company.social?.facebook,
      company.social?.linkedin,
    ].filter(Boolean),
    priceRange: "$$",
  };
}

export function getWebsiteSchema() {
  return {
    "@context": "https://schema.org",
    "@type": "WebSite",
    "@id": `${siteConfig.url}/#website`,
    url: siteConfig.url,
    name: company.name,
    description: siteConfig.defaultDescription,
    publisher: { "@id": `${siteConfig.url}/#organization` },
  };
}

/** Page-level schema — helps Google pick the correct thumbnail for /about etc. */
export function getWebPageSchema({ name, path, description, imagePath, imageAlt }) {
  const pageUrl = path.startsWith("http") ? path : `${siteConfig.url}${path.startsWith("/") ? path : `/${path}`}`;
  const imageUrl = imagePath.startsWith("http")
    ? imagePath
    : `${siteConfig.url}${imagePath.startsWith("/") ? imagePath : `/${imagePath}`}`;

  return {
    "@context": "https://schema.org",
    "@type": "WebPage",
    "@id": `${pageUrl}#webpage`,
    url: pageUrl,
    name,
    description,
    inLanguage: "en-AU",
    isPartOf: { "@id": `${siteConfig.url}/#website` },
    about: { "@id": `${siteConfig.url}/#organization` },
    primaryImageOfPage: {
      "@type": "ImageObject",
      url: imageUrl,
      caption: imageAlt || name,
    },
  };
}

export function getServiceSchema(service) {
  return {
    "@context": "https://schema.org",
    "@type": "Service",
    name: service.name,
    description: service.shortDescription,
    provider: { "@id": `${siteConfig.url}/#organization` },
    areaServed: [
      { "@type": "Country", name: "Australia" },
      { "@type": "State", name: "Victoria" },
      { "@type": "City", name: "Melbourne" },
    ],
    serviceType: service.name,
  };
}

export function getBreadcrumbSchema(items) {
  return {
    "@context": "https://schema.org",
    "@type": "BreadcrumbList",
    itemListElement: items.map((item, index) => ({
      "@type": "ListItem",
      position: index + 1,
      name: item.name,
      item: `${siteConfig.url}${item.path}`,
    })),
  };
}

export function getServicesListSchema() {
  return services.map((s) => getServiceSchema(s));
}

export function getArticleSchema(post) {
  return {
    "@context": "https://schema.org",
    "@type": "BlogPosting",
    headline: post.title,
    description: post.excerpt,
    image: post.coverImage ? `${siteConfig.url}${post.coverImage}` : undefined,
    author: {
      "@type": "Organization",
      name: post.author || company.name,
    },
    publisher: { "@id": `${siteConfig.url}/#organization` },
    datePublished: post.publishedAt,
    dateModified: post.publishedAt,
    mainEntityOfPage: {
      "@type": "WebPage",
      "@id": `${siteConfig.url}/blog/${post.slug}`,
    },
    url: `${siteConfig.url}/blog/${post.slug}`,
    keywords: post.tags?.join(", "),
  };
}

export function getReviewsSchema(reviews) {
  if (!reviews?.length) return null;

  const ratings = reviews.map((r) => r.rating);
  const average = ratings.reduce((a, b) => a + b, 0) / ratings.length;

  return {
    "@context": "https://schema.org",
    "@type": "LocalBusiness",
    "@id": `${siteConfig.url}/#organization`,
    name: company.name,
    review: reviews.map((r) => ({
      "@type": "Review",
      author: { "@type": "Person", name: r.reviewerName },
      reviewRating: {
        "@type": "Rating",
        ratingValue: r.rating,
        bestRating: 5,
      },
      reviewBody: r.reviewText,
      datePublished: r.reviewDate,
      url: r.googleReviewUrl,
    })),
    aggregateRating: {
      "@type": "AggregateRating",
      ratingValue: Math.round(average * 10) / 10,
      reviewCount: reviews.length,
      bestRating: 5,
    },
  };
}

export function JsonLd({ data }) {
  return (
    <script
      type="application/ld+json"
      dangerouslySetInnerHTML={{ __html: JSON.stringify(data) }}
    />
  );
}
