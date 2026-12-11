// Auto-generated from AIViewScope Swift sampleData
class LlmModel {
  final String id;
  final String name;
  final String size;
  final String org;
  final String update;
  final String lic;
  final String content;
  final String link;

  const LlmModel({required this.id, required this.name, required this.size,
      required this.org, required this.update, required this.lic,
      required this.content, required this.link});

  factory LlmModel.fromJson(Map<String, dynamic> j) => LlmModel(
        id: j['id'] as String? ?? '',
        name: j['LLM name'] as String? ?? '',
        size: j['Model Size'] as String? ?? '',
        org: j['Org'] as String? ?? '',
        update: j['Latest Update'] as String? ?? '',
        lic: j['OpenSource Type'] as String? ?? '',
        content: j['content'] as String? ?? '',
        link: j['link'] as String? ?? '',
      );
}

const List<LlmModel> kLlmModels = [
  LlmModel(id: "1", name: "T5", size: "11B", org: "Google", update: "October 2019", lic: "Apache 2.0", content: "Exploring the Limits of Transfer Learning with a Unified Text-to-Text Transformer.", link: "https://github.com/google-research/text-to-text-transfer-transformer"),
  LlmModel(id: "2", name: "RWKV 4", size: "14B", org: "BlinkDL", update: "August 2021", lic: "Apache 2.0", content: "The RWKV Language Model with transformer-level LLM performance.", link: "https://github.com/BlinkDL/RWKV-LM#rwkv-parallelizable-rnn-with-transformer-level-llm-performance-pronounced-as-rwakuv-from-4-major-params-r-w-k-v"),
  LlmModel(id: "3", name: "GPT-NeoX-20B", size: "20B", org: "EleutherAI", update: "April 2022", lic: "Apache 2.0", content: "GPT-NeoX-20B: An Open-Source Autoregressive Language Model.", link: "https://huggingface.co/EleutherAI/gpt-neox-20b"),
  LlmModel(id: "4", name: "YaLM-100B", size: "100B", org: "Yandex", update: "June 2022", lic: "Apache 2.0", content: "Yandex publishes YaLM 100B, the largest GPT-like neural network in open source.", link: "https://github.com/yandex/YaLM-100B/"),
  LlmModel(id: "5", name: "UL2", size: "20B", org: "Google", update: "October 2022", lic: "Apache 2.0", content: "UL2 20B: An Open Source Unified Language Learner.", link: "https://github.com/google-research/google-research/tree/master/ul2"),
  LlmModel(id: "6", name: "Bloom", size: "176B", org: "BigScience", update: "November 2022", lic: "OpenRAIL-M v1", content: "BLOOM: A 176B-Parameter Open-Access Multilingual Language Model.", link: "https://huggingface.co/bigscience/bloom"),
  LlmModel(id: "7", name: "ChatGLM", size: "6B", org: "THUDM", update: "March 2023", lic: "Custom with Usage Restrictions", content: "ChatGLM: Open bilingual chat model with 6B parameters.", link: "https://github.com/THUDM/ChatGLM-6B/blob/main/README_en.md"),
  LlmModel(id: "8", name: "Cerebras-GPT", size: "13B", org: "Cerebras", update: "March 2023", lic: "Apache 2.0", content: "Cerebras-GPT: A Family of Open, Compute-efficient, Large Language Models.", link: "https://huggingface.co/cerebras/Cerebras-GPT-13B"),
  LlmModel(id: "9", name: "Open Assistant", size: "12B", org: "LAION", update: "March 2023", lic: "Apache 2.0", content: "Democratizing Large Language Model Alignment with Pythia family.", link: "https://huggingface.co/OpenAssistant/oasst-sft-4-pythia-12b-epoch-3.5"),
  LlmModel(id: "10", name: "Pythia", size: "12B", org: "EleutherAI", update: "April 2023", lic: "Apache 2.0", content: "Pythia: A Suite for Analyzing Large Language Models Across Training and Scaling", link: "https://huggingface.co/EleutherAI/pythia-12b"),
  LlmModel(id: "11", name: "Dolly", size: "12B", org: "Databricks", update: "April 2023", lic: "MIT", content: "Free Dolly: Introducing the World's First Truly Open Instruction-Tuned LLM.", link: "https://huggingface.co/databricks/dolly-v2-12b"),
  LlmModel(id: "12", name: "StableLM-Alpha", size: "65B", org: "Stability AI", update: "April 2023", lic: "CC BY-SA-4.0", content: "Stability AI Launches the First of its StableLM Suite of Language Models.", link: "https://huggingface.co/stabilityai/stablelm-base-alpha-7b"),
  LlmModel(id: "13", name: "FastChat-T5", size: "3B", org: "LMSYS", update: "April 2023", lic: "Apache 2.0", content: "Compact and commercial-friendly chatbot.", link: "https://huggingface.co/lmsys/fastchat-t5-3b-v1.0"),
  LlmModel(id: "14", name: "DLite", size: "1.5B", org: "AI Squared", update: "May 2023", lic: "Apache 2.0", content: "Announcing DLite V2: Lightweight, Open LLMs That Can Run Anywhere.", link: "https://medium.com/ai-squared/announcing-dlite-v2-lightweight-open-llms-that-can-run-anywhere-a852e5978c6e"),
  LlmModel(id: "15", name: "h2oGPT", size: "20B", org: "H2O.ai", update: "May 2023", lic: "Apache 2.0", content: "Building the World's Best Open-Source Large Language Model: H2O.ai's Journey.", link: "https://github.com/h2oai/h2ogpt"),
  LlmModel(id: "16", name: "MPT-7B", size: "7B", org: "MosaicML", update: "May 2023", lic: "Apache 2.0, CC BY-SA-3.0", content: "Introducing MPT-7B: A New Standard for Open-Source, Commercially Usable LLMs.", link: "https://huggingface.co/mosaicml/mpt-7b"),
  LlmModel(id: "17", name: "RedPajama-INCITE", size: "7B", org: "Together", update: "May 2023", lic: "Apache 2.0", content: "Releasing 3B and 7B RedPajama-INCITE family of models.", link: "https://huggingface.co/togethercomputer/RedPajama-INCITE-7B-Base"),
  LlmModel(id: "18", name: "OpenLLaMA", size: "13B", org: "OpenLM", update: "May 2023", lic: "Apache 2.0", content: "OpenLLaMA: An Open Reproduction of LLaMA.", link: "https://huggingface.co/openlm-research/open_llama_13b"),
  LlmModel(id: "19", name: "Falcon", size: "180B", org: "TII", update: "May 2023", lic: "Apache 2.0", content: "The RefinedWeb Dataset for Falcon LLM: Outperforming Curated Corpora with Web Data.", link: "https://huggingface.co/tiiuae/falcon-180B"),
  LlmModel(id: "20", name: "LLaMA 2", size: "70B", org: "Meta", update: "June 2023", lic: "Custom with Usage Restrictions", content: "Llama 2: Open Foundation and Fine-Tuned Chat Models.", link: "https://huggingface.co/meta-llama/Llama-2-70b"),
  LlmModel(id: "21", name: "ChatGLM2", size: "6B", org: "THUDM", update: "June 2023", lic: "Custom with Usage Restrictions", content: "ChatGLM2-6B: Enhanced bilingual chat model with improved performance.", link: "https://huggingface.co/THUDM/chatglm2-6b"),
  LlmModel(id: "22", name: "Llama Scout", size: "17B", org: "Meta", update: "April 2025", lic: "Apache 2.0", content: "Mixture-of-experts (MoE) architecture and fusion native multimodality.", link: "https://huggingface.co/meta-llama/Llama-4-Scout-17B-16E"),
  LlmModel(id: "23", name: "Jais-13b", size: "13B", org: "Core42", update: "August 2023", lic: "Apache 2.0", content: "Jais and Jais-chat: Arabic-Centric Foundation and Instruction-Tuned Open Generative Large Language Models.", link: "https://huggingface.co/core42/jais-13b"),
  LlmModel(id: "24", name: "OpenHermes", size: "13B", org: "Nous Research", update: "September 2023", lic: "MIT", content: "OpenHermes: Open access chat LLM with improved instruction following.", link: "https://llm.extractum.io/model/teknium%2FOpenHermes-2.5-Mistral-7B,4i77pGfmntbDczv7CzizSk"),
  LlmModel(id: "25", name: "OpenLM", size: "7B", org: "ML Foundations", update: "September 2023", lic: "MIT", content: "Open LM: A minimal but performative language modeling repository.", link: "https://github.com/mlfoundations/open_lm"),
  LlmModel(id: "26", name: "Mistral 7B", size: "7B", org: "Mistral AI", update: "September 2023", lic: "Apache 2.0", content: "Mistral 7B: A new state-of-the-art open model.", link: "https://huggingface.co/mistralai/Mistral-7B-Instruct-v0.1"),
  LlmModel(id: "27", name: "ChatGLM3", size: "6B", org: "THUDM", update: "October 2023", lic: "Custom with Usage Restrictions", content: "ChatGLM3: Enhanced multilingual chat model with improved performance.", link: "https://huggingface.co/THUDM/chatglm3-6b"),
  LlmModel(id: "28", name: "Skywork", size: "13B", org: "Skywork AI", update: "October 2023", lic: "Custom with Usage Restrictions", content: "Skywork: A strong foundation model with math capabilities.", link: "https://huggingface.co/Skywork/Skywork-13B-Base"),
  LlmModel(id: "29", name: "Jais-30b", size: "30B", org: "Core42", update: "October 2023", lic: "Apache 2.0", content: "Jais-30B: Advancing Arabic language capabilities.", link: "https://huggingface.co/core42/jais-30b-v1"),
  LlmModel(id: "30", name: "Yi-34B", size: "34B", org: "01.AI", update: "November 2023", lic: "Apache 2.0", content: "Yi Series: High-performance open foundation models.", link: "https://huggingface.co/01-ai/Yi-34B"),
  LlmModel(id: "31", name: "Mixtral-8x7B", size: "47B", org: "Mistral AI", update: "December 2023", lic: "Apache 2.0", content: "Mixtral: A Sparse Mixture of Experts.", link: "https://huggingface.co/mistralai/Mixtral-8x7B-v0.1"),
  LlmModel(id: "32", name: "Solar-10.7B", size: "10.7B", org: "Upstage", update: "December 2023", lic: "Apache 2.0", content: "Solar: Optimized for both English and Code.", link: "https://huggingface.co/upstage/SOLAR-10.7B-v1.0"),
  LlmModel(id: "33", name: "DeepSeek", size: "67B", org: "DeepSeek", update: "December 2023", lic: "Custom with Usage Restrictions", content: "DeepSeek LLM: Specialized in Code Generation.", link: "https://github.com/deepseek-ai/deepseek-LLM"),
  LlmModel(id: "34", name: "Phi-2", size: "2.7B", org: "Microsoft", update: "December 2023", lic: "MIT", content: "Phi-2: Small Language Model with Amazing Capabilities.", link: "https://huggingface.co/microsoft/phi-2"),
  LlmModel(id: "35", name: "Nous-Hermes-2", size: "13B", org: "Nous Research", update: "January 2024", lic: "Apache 2.0", content: "Nous-Hermes-2: Enhanced Instruction Following.", link: "https://huggingface.co/NousResearch/Nous-Hermes-2-Yi-34b"),
  LlmModel(id: "36", name: "StableLM 2", size: "12B", org: "Stability AI", update: "January 2024", lic: "Apache 2.0", content: "StableLM 2: Next Generation Language Model.", link: "https://stability.ai/news/introducing-stable-lm-2-12b"),
  LlmModel(id: "37", name: "Salamadra 2B", size: "2B", org: "Mistral AI", update: "May 2024", lic: "Apache 2.0", content: "Decoder-only transformer model trained across 35 languages.", link: "https://huggingface.co/BSC-LT/salamandra-2b"),
  LlmModel(id: "38", name: "RWKV 5", size: "7B", org: "BlinkDL", update: "January 2024", lic: "Apache 2.0", content: "RWKV 5: Advanced RNN-based language model.", link: "https://github.com/BlinkDL/RWKV-LM"),
  LlmModel(id: "39", name: "OLMo", size: "7B", org: "AI2", update: "February 2024", lic: "Apache 2.0", content: "A truly open language model with comprehensive documentation.", link: "https://huggingface.co/allenai/OLMo-7B"),
  LlmModel(id: "40", name: "Qwen1.5", size: "72B", org: "Alibaba", update: "February 2024", lic: "Custom with Usage Restrictions", content: "Introducing Qwen1.5: Advanced multilingual capabilities.", link: "https://huggingface.co/Qwen/Qwen1.5-0.5B"),
  LlmModel(id: "41", name: "LWM", size: "1M", org: "LargeWorldModel", update: "February 2024", lic: "Custom with Usage Restrictions", content: "Large World Model with extended context length.", link: "https://github.com/LargeWorldModel/LWM"),
  LlmModel(id: "42", name: "Gemma", size: "7B", org: "Google", update: "February 2024", lic: "Custom with Usage Restrictions", content: "Introducing Gemma: Google's open model series.", link: "https://huggingface.co/google/gemma-7b"),
  LlmModel(id: "43", name: "DeepSeek R1", size: "70B", org: "DeepSeek", update: "January 2025", lic: "MIT", content: "Uses MoE architecture for efficient, scalable AI.", link: "https://huggingface.co/deepseek-ai/DeepSeek-R1"),
  LlmModel(id: "44", name: "Qwen1.5 MoE", size: "14.3B", org: "Alibaba", update: "March 2024", lic: "Custom with Usage Restrictions", content: "Matching 7B Model Performance with 1/3 Activated Parameters.", link: "https://huggingface.co/Qwen/Qwen1.5-MoE"),
  LlmModel(id: "45", name: "Jamba 0.1", size: "52B", org: "AI21 Labs", update: "March 2024", lic: "Apache 2.0", content: "Groundbreaking SSM-Transformer Model.", link: "https://www.ai21.com/blog/introducing-jamba"),
  LlmModel(id: "46", name: "Qwen1.5 32B", size: "32B", org: "Alibaba", update: "April 2024", lic: "Custom with Usage Restrictions", content: "Fitting the Capstone of the Qwen1.5 Language Model Series.", link: "https://huggingface.co/Qwen/Qwen1.5-32B"),
  LlmModel(id: "47", name: "Mamba-7B", size: "7B", org: "Toyota Research", update: "April 2024", lic: "Apache 2.0", content: "State-space model with RNN architecture.", link: "https://huggingface.co/tiiuae/falcon-mamba-7b"),
  LlmModel(id: "48", name: "Mixtral8x22B", size: "141B", org: "Mistral AI", update: "April 2024", lic: "Apache 2.0", content: "Cheaper, Better, Faster, Stronger: Advanced mixture of experts model.", link: "https://huggingface.co/mistralai/Mixtral-8x7B-v0.1"),
  LlmModel(id: "49", name: "Llama 3", size: "70B", org: "Meta", update: "April 2024", lic: "Custom with Usage Restrictions", content: "Meta's latest open model with enhanced capabilities.", link: "https://www.valuecoders.com/blog/ai-ml/what-is-meta-llama-3-large-language-model"),
  LlmModel(id: "50", name: "Phi-3 Mini", size: "3.8B", org: "Microsoft", update: "April 2024", lic: "MIT", content: "Redefining what's possible with small language models.", link: "https://ollama.com/library/phi3:mini"),
  LlmModel(id: "51", name: "OpenELM", size: "3B", org: "Apple", update: "April 2024", lic: "Custom Open License", content: "Efficient Language Model Family with Open Training Framework.", link: "https://huggingface.co/apple/OpenELM"),
  LlmModel(id: "52", name: "Snowflake Arctic", size: "480B", org: "Snowflake", update: "April 2024", lic: "Apache 2.0", content: "The Best LLM for Enterprise AI — Efficiently Intelligent, Truly Open.", link: "https://huggingface.co/Snowflake/snowflake-arctic-embed-m"),
  LlmModel(id: "53", name: "RWKV 6 v2.1", size: "7B", org: "BlinkDL", update: "May 2024", lic: "Apache 2.0", content: "Advanced RNN-based language model with improved performance.", link: "https://github.com/BlinkDL/RWKV-LM"),
  LlmModel(id: "54", name: "DeepSeek-V2", size: "236B", org: "DeepSeek AI", update: "May 2024", lic: "Custom with Usage Restrictions", content: "A Strong, Economical, and Efficient Mixture-of-Experts Language Model.", link: "https://huggingface.co/deepseek-ai/deepseek-moe-16b-base"),
  LlmModel(id: "55", name: "Phi-4", size: "14B", org: "Microsoft", update: "December 2024", lic: "MIT", content: "Advanced reasoning in a compact and efficient model.", link: "https://huggingface.co/microsoft/phi-4"),
  LlmModel(id: "56", name: "YuLan-Mini", size: "14B", org: "YuLan Team", update: "December 2024", lic: "MIT", content: "YuLan-Mini: An Open Data-efficient Language Model.", link: "https://huggingface.co/yulan-team/YuLan-Mini"),
  LlmModel(id: "57", name: "Selene Mini", size: "8B", org: "Atla AI", update: "January 2025", lic: "Apache 2.0", content: "Atla Selene Mini: A General Purpose Evaluation Model.", link: "https://huggingface.co/AtlaAI/Selene-1-Mini-Llama-3.1-8B"),
  LlmModel(id: "58", name: "Cohere Command", size: "52B", org: "Cohere", update: "January 2025", lic: "Custom with Usage Restrictions", content: "Advanced language model optimized for enterprise use cases.", link: "https://cohere.com/models/command"),
  LlmModel(id: "59", name: "Inflection-2.5", size: "380B", org: "Inflection AI", update: "January 2025", lic: "Custom with Usage Restrictions", content: "Pushing the boundaries of conversational AI.", link: "https://inflection.ai/inflection-2"),
  LlmModel(id: "60", name: "Falcon-11B", size: "11B", org: "TII", update: "February 2025", lic: "Apache 2.0", content: "Enhanced version of Falcon with improved reasoning.", link: "https://huggingface.co/tiiuae/falcon-11B"),
  LlmModel(id: "61", name: "SteerLM", size: "7B", org: "Intel", update: "February 2025", lic: "Apache 2.0", content: "Controllable language model with enhanced steering capabilities.", link: "https://github.com/intel/neural-compressor"),
  LlmModel(id: "62", name: "Gemini Ultra 2", size: "3.5T", org: "Google", update: "March 2025", lic: "Proprietary", content: "Next generation multimodal AI system.", link: "https://deepmind.google/technologies/gemini/"),
  LlmModel(id: "63", name: "Mistral Large", size: "32B", org: "Mistral AI", update: "March 2025", lic: "Apache 2.0", content: "Advanced reasoning with enhanced multilingual support.", link: "https://mistral.ai/news/mistral-large/"),
  LlmModel(id: "65", name: "DeepSeek V2-Lite", size: "16B", org: "DeepSeek", update: "March 2025", lic: "Apache 2.0", content: "Mid-size scale mixture of experts model.", link: "https://github.com/deepseek-ai/DeepSeek-V2"),
  LlmModel(id: "71", name: "Gemma-2", size: "8B", org: "Google", update: "May 2025", lic: "Custom with Usage Restrictions", content: "Enhanced version of Gemma with improved performance.", link: "https://huggingface.co/google/gemma-2b"),
  LlmModel(id: "75", name: "StarCoder", size: "15B", org: "BigCode", update: "May 2023", lic: "OpenRAIL-M v1", content: "A State-of-the-Art LLM for Code with 8K context window.", link: "https://huggingface.co/bigcode/starcoder"),
  LlmModel(id: "76", name: "StarChat Alpha", size: "16B", org: "HuggingFace", update: "May 2023", lic: "OpenRAIL-M v1", content: "Creating a Coding Assistant with StarCoder.", link: "https://huggingface.co/HuggingFaceH4/starchat-alpha"),
  LlmModel(id: "77", name: "Replit Code", size: "3B", org: "Replit", update: "May 2023", lic: "CC BY-SA-4.0", content: "Training a SOTA Code LLM in 1 week with infinite context window.", link: "https://huggingface.co/replit/replit-code-v1-3b"),
  LlmModel(id: "78", name: "CodeT5+", size: "16B", org: "Salesforce", update: "May 2023", lic: "BSD-3-Clause", content: "Open Code LLMs for Code Understanding and Generation.", link: "https://github.com/salesforce/CodeT5/tree/main/CodeT5+"),
  LlmModel(id: "79", name: "Code Llama", size: "34B", org: "Meta", update: "August 2023", lic: "Apache", content: "Open Foundation Models for Code. Available in multiple sizes from 7B to 34B parameters.", link: "https://github.com/facebookresearch/codellama"),
];
