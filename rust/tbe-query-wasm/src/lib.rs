//! WebAssembly (`wasm-bindgen`) bindings for `tbe-query-core`.
//!
//! Designed to run inside a Web Worker on the Topology by Example static site (`/query/`).

use tbe_query_core::{QueryEngine, SearchBudget};
use wasm_bindgen::prelude::*;

#[wasm_bindgen]
pub struct WasmQueryEngine {
    inner: QueryEngine,
}

#[wasm_bindgen]
impl WasmQueryEngine {
    #[wasm_bindgen(constructor)]
    pub fn new(kb_json: &str) -> Result<WasmQueryEngine, JsValue> {
        let inner = QueryEngine::from_json(kb_json)
            .map_err(|e| JsValue::from_str(&format!("invalid KB JSON: {e}")))?;
        Ok(WasmQueryEngine { inner })
    }

    pub fn parse(&self, query: &str) -> Result<String, JsValue> {
        let q = self
            .inner
            .parse(query)
            .map_err(|e| JsValue::from_str(&e.to_string()))?;
        Ok(q.to_string())
    }

    #[allow(clippy::too_many_arguments)]
    pub fn run(
        &self,
        query: &str,
        max_depth: usize,
        max_nodes: usize,
        sweep_axioms: bool,
        timeout_ms: Option<u32>,
        max_witnesses: Option<usize>,
        include_partial: Option<bool>,
    ) -> Result<String, JsValue> {
        let budget = SearchBudget {
            max_construction_depth: max_depth,
            max_construction_nodes: max_nodes,
            max_candidates_per_var: 120,
            max_prover_nodes: 2000,
            timeout_ms: timeout_ms.map(u64::from).unwrap_or(1000),
            max_witnesses,
            include_partial: include_partial.unwrap_or(false),
        };
        let res = self
            .inner
            .run(query, budget, sweep_axioms)
            .map_err(|e| JsValue::from_str(&e))?;
        serde_json::to_string(&res).map_err(|e| JsValue::from_str(&e.to_string()))
    }

    pub fn describe(&self, name: &str) -> Result<String, JsValue> {
        let val = self
            .inner
            .describe(name)
            .map_err(|e| JsValue::from_str(&e))?;
        serde_json::to_string(&val).map_err(|e| JsValue::from_str(&e.to_string()))
    }

    pub fn search(&self, query: &str, limit: usize) -> Result<String, JsValue> {
        let val = self.inner.search_symbols(query, limit);
        serde_json::to_string(&val).map_err(|e| JsValue::from_str(&e.to_string()))
    }
}
