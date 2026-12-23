//! Hot inner loops of the Python tooling, exposed through `topology_by_example._query`.
//!
//! Each kernel reproduces a Python reference implementation exactly (same results, same order),
//! and the Python test suite compares the two on the real content.

pub mod cardinals;
pub mod catshape;
pub mod ci_shards;
pub mod cosets;
pub mod fingerprint;
pub mod finitesums;
pub mod frontmatter;
pub mod htmlscan;
pub mod kbindex;
pub mod leanhl;
#[cfg(test)]
mod leanhl_ref;
pub mod leanparse;
pub mod leanscan;
pub mod lp;
pub mod md;
pub mod mdlinks;
pub mod modelcount;
pub mod par;
pub mod poset;
pub mod propagate;
pub mod readertext;
pub mod refindex;
pub mod rewrite;
pub mod satproject;
pub mod sumclosure;
pub mod notation;
pub mod piprover;
pub mod texlint;
pub mod theory;
pub mod unitprop;
pub mod yamlsubset;
