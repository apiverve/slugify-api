using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.Slugify
{
    /// <summary>
    /// Query options for the Slugify API
    /// </summary>
    public class SlugifyQueryOptions
    {
        /// <summary>
        /// The text to convert to a slug
        /// </summary>
        [JsonProperty("text")]
        public string Text { get; set; }

        /// <summary>
        /// The separator character
        /// </summary>
        [JsonProperty("separator")]
        public string Separator { get; set; }

        /// <summary>
        /// Convert to lowercase (default: true)
        /// </summary>
        [JsonProperty("lowercase")]
        public bool? Lowercase { get; set; }

        /// <summary>
        /// Language of Cyrillic text: uk applies the Ukrainian national transliteration (Щастя -> shchastia), ru keeps the Russian-style scheme. When left out, Ukrainian is detected from the letters і, ї, є and ґ
        /// </summary>
        [JsonProperty("lang")]
        public string Lang { get; set; }
    }
}
