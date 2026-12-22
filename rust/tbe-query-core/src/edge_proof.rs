//! Lean derivations of relational edges.
//!
//! A law about a map `f : X → Y` consumes a statement `∃ f : X → Y, P f`. When the query asserts
//! that very statement nothing is needed. Otherwise the edge's recorded derivation is replayed as
//! one term, whose premises are statements that do occur in the surrounding proof: asserted
//! relations, homeomorphisms, and the properties used in upgrades.

use crate::ast::{EmbedQuals, MapQuals};
use crate::kb::KbIndex;
use crate::proof::{cond_lean_at, embed_quals_lean, map_quals_lean, prop_lean_at};
use crate::relation::{EdgeGuard, EmbedEdge, HomeoSource, RelEdge, RelProvenance, StructuralMap, SurjEdge};
use std::collections::BTreeSet;
use std::sync::Arc;

/// An embedding as a term, with proofs of the qualifiers it has.
struct EmbedTerm {
    map: String,
    emb: String,
    closed: Option<String>,
    open: Option<String>,
    dense: Option<String>,
}

/// A continuous surjection as a term, with proofs of the qualifiers it has.
#[derive(Default)]
struct SurjTerm {
    map: String,
    cont: String,
    surj: String,
    open: Option<String>,
    closed: Option<String>,
    quotient: Option<String>,
    compact: Option<String>,
    connected: Option<String>,
    finite: Option<String>,
    disconnected: Option<String>,
}

struct Builder<'a> {
    space: &'a dyn Fn(usize) -> String,
    kb: &'a KbIndex,
    /// Statements and binder names of the instance premises, which must come first.
    instances: Vec<(String, String)>,
    /// Statements and binder patterns of the other premises.
    premises: Vec<(String, String)>,
    /// Construction maps used, with the statements they prove.
    structural: Vec<(String, Arc<StructuralMap>)>,
}

fn exists_map(s: &str, t: &str, pred: &str) -> String {
    format!("∃ f : ({s}) → ({t}), {pred}")
}

impl Builder<'_> {
    /// Assume `ty`, destructured by `pattern` with `#` replaced by the index of the premise.
    fn premise(&mut self, ty: String, pattern: &str) -> usize {
        if let Some(i) = self.premises.iter().position(|(t, _)| *t == ty) {
            return i;
        }
        let i = self.premises.len();
        self.premises.push((ty, pattern.replace('#', &i.to_string())));
        i
    }

    fn instance(&mut self, space: usize, prop: usize) {
        let ty = prop_lean_at(self.kb, &self.kb.kb.properties[prop].id, &(self.space)(space), true);
        if !self.instances.iter().any(|(t, _)| *t == ty) {
            let name = format!("_i{}", self.instances.len());
            self.instances.push((ty, name));
        }
    }

    fn structural(&mut self, ty: &str, map: &Arc<StructuralMap>) {
        if !self.structural.iter().any(|(t, _)| t == ty) {
            self.structural.push((ty.to_string(), map.clone()));
        }
    }

    fn homeo(&mut self, of: &HomeoSource) -> String {
        match of {
            HomeoSource::Assumed { left, right } => {
                let ty = format!("Nonempty (({}) ≃ₜ ({}))", (self.space)(*left), (self.space)(*right));
                format!("e{}", self.premise(ty, "⟨e#⟩"))
            }
            HomeoSource::ClosedDense(edge) => {
                let t = self.embed(edge);
                let closed = t.closed.unwrap_or_default();
                let dense = t.dense.unwrap_or_default();
                format!(
                    "(({}).toHomeomorphOfSurjective (Set.range_eq_univ.mp \
                     (({closed}).isClosed_range.closure_eq.symm.trans ({dense}).closure_range)))",
                    t.emb
                )
            }
        }
    }

    fn embed(&mut self, edge: &EmbedEdge) -> EmbedTerm {
        match &edge.prov {
            RelProvenance::QueryAssumption => self.embed_leaf(edge).1,
            RelProvenance::Structural(map) => {
                let (ty, term) = self.embed_leaf(edge);
                self.structural(&ty, map);
                term
            }
            RelProvenance::Homeo { of, symm } => {
                let e = self.homeo(of);
                let e = if *symm { format!("{e}.symm") } else { e };
                EmbedTerm {
                    emb: format!("{e}.isEmbedding"),
                    closed: Some(format!("{e}.isClosedEmbedding")),
                    open: Some(format!("{e}.isOpenEmbedding")),
                    dense: Some(format!("{e}.surjective.denseRange")),
                    map: e,
                }
            }
            RelProvenance::CompactToT2 { from, compact, t2 } => {
                self.instance(edge.source, *compact);
                self.instance(edge.target, *t2);
                let t = self.embed(from);
                EmbedTerm {
                    closed: Some(format!("({0}).continuous.isClosedEmbedding ({0}).injective", t.emb)),
                    ..t
                }
            }
            RelProvenance::Composed { first, second } => {
                let f = self.embed(first);
                let g = self.embed(second);
                let comp = |g: Option<String>, f: Option<String>| {
                    g.zip(f).map(|(g, f)| format!("({g}).comp ({f})"))
                };
                EmbedTerm {
                    map: format!("({}) ∘ ({})", g.map, f.map),
                    closed: comp(g.closed, f.closed),
                    open: comp(g.open, f.open),
                    dense: comp(g.dense, f.dense).map(|d| format!("{d} ({}).continuous", g.emb)),
                    emb: format!("({}).comp ({})", g.emb, f.emb),
                }
            }
        }
    }

    /// An edge whose statement is itself a premise, together with that statement.
    fn embed_leaf(&mut self, edge: &EmbedEdge) -> (String, EmbedTerm) {
        let q = edge.quals;
        let ty = exists_map(&(self.space)(edge.source), &(self.space)(edge.target), embed_quals_lean(q));
        let mut names = vec!["f#"];
        if q.closed {
            names.push("hc#");
        }
        if q.open {
            names.push("ho#");
        }
        if !q.closed && !q.open {
            names.push("hf#");
        }
        if q.dense {
            names.push("hd#");
        }
        let i = self.premise(ty.clone(), &format!("⟨{}⟩", names.join(", ")));
        let term = EmbedTerm {
            map: format!("f{i}"),
            emb: if q.closed {
                format!("hc{i}.isEmbedding")
            } else if q.open {
                format!("ho{i}.isEmbedding")
            } else {
                format!("hf{i}")
            },
            closed: q.closed.then(|| format!("hc{i}")),
            open: q.open.then(|| format!("ho{i}")),
            dense: q.dense.then(|| format!("hd{i}")),
        };
        (ty, term)
    }

    fn surject(&mut self, edge: &SurjEdge) -> SurjTerm {
        match &edge.prov {
            RelProvenance::QueryAssumption => self.surject_leaf(edge).1,
            RelProvenance::Structural(map) => {
                let (ty, term) = self.surject_leaf(edge);
                self.structural(&ty, map);
                term
            }
            RelProvenance::Homeo { of, symm } => {
                let e = self.homeo(of);
                let e = if *symm { format!("{e}.symm") } else { e };
                SurjTerm {
                    cont: format!("{e}.continuous"),
                    surj: format!("{e}.surjective"),
                    open: Some(format!("{e}.isOpenMap")),
                    closed: Some(format!("{e}.isClosedMap")),
                    quotient: Some(format!("{e}.isQuotientMap")),
                    compact: Some(format!(
                        "fun _ ↦ {e}.isClosedEmbedding.isCompact_preimage isCompact_singleton"
                    )),
                    connected: Some(format!("fun _ ↦ {e}.isConnected_preimage.mpr isConnected_singleton")),
                    finite: Some(format!(
                        "fun _ ↦ (Set.finite_singleton _).preimage {e}.injective.injOn"
                    )),
                    disconnected: Some(format!(
                        "fun _ _ ht _ ↦ (Set.subsingleton_singleton.preimage {e}.injective).anti ht"
                    )),
                    map: e,
                }
            }
            RelProvenance::CompactToT2 { from, compact, t2 } => {
                self.instance(edge.source, *compact);
                self.instance(edge.target, *t2);
                let t = self.surject(from);
                SurjTerm {
                    closed: Some(format!("({}).isClosedMap", t.cont)),
                    quotient: Some(format!("({0}).isClosedMap.isQuotientMap ({0}) ({1})", t.cont, t.surj)),
                    compact: Some(format!(
                        "fun _ ↦ (isClosed_singleton.preimage ({})).isCompact",
                        t.cont
                    )),
                    ..t
                }
            }
            RelProvenance::Composed { first, second } => {
                let f = self.surject(first);
                let g = self.surject(second);
                let comp = |g: &Option<String>, f: &Option<String>| {
                    g.as_ref().zip(f.as_ref()).map(|(g, f)| format!("({g}).comp ({f})"))
                };
                let proper = |t: &SurjTerm| {
                    t.closed.as_ref().zip(t.compact.as_ref()).map(|(closed, compact)| {
                        format!(
                            "isProperMap_iff_isClosedMap_and_compact_fibers.mpr ⟨{}, {closed}, {compact}⟩",
                            t.cont
                        )
                    })
                };
                SurjTerm {
                    map: format!("({}) ∘ ({})", g.map, f.map),
                    cont: format!("({}).comp ({})", g.cont, f.cont),
                    surj: format!("({}).comp ({})", g.surj, f.surj),
                    open: comp(&g.open, &f.open),
                    closed: comp(&g.closed, &f.closed),
                    quotient: comp(&g.quotient, &f.quotient),
                    compact: comp(&proper(&g), &proper(&f))
                        .map(|p| format!("fun _ ↦ ({p}).isCompact_preimage isCompact_singleton")),
                    connected: None,
                    finite: g.finite.zip(f.finite).map(|(g, f)| {
                        format!("fun z ↦ (({g} : ∀ y, (_ ⁻¹' {{y}}).Finite) z).preimage' fun y _ ↦ ({f} : ∀ y, (_ ⁻¹' {{y}}).Finite) y")
                    }),
                    disconnected: g.disconnected.zip(f.disconnected).map(|(g, h)| {
                        format!(
                            "fun z t ht hp x hx y hy ↦ ({h} : ∀ y, IsTotallyDisconnected (_ ⁻¹' {{y}})) \
                             (({map}) x) t (fun w hw ↦ ({g} : ∀ y, IsTotallyDisconnected (_ ⁻¹' {{y}})) z \
                             (({map}) '' t) (Set.image_subset_iff.mpr ht) (hp.image _ ({cont}).continuousOn) \
                             ⟨w, hw, rfl⟩ ⟨x, hx, rfl⟩) hp hx hy",
                            map = f.map,
                            cont = f.cont,
                        )
                    }),
                }
            }
        }
    }

    fn surject_leaf(&mut self, edge: &SurjEdge) -> (String, SurjTerm) {
        // The components follow `map_quals_lean`.
        let q = edge.quals.close();
        let ty = exists_map(&(self.space)(edge.source), &(self.space)(edge.target), map_quals_lean(q));
        let fibres = q.perfect || q.proper || q.cell_like || q.monotone || q.finite_to_one || q.light;
        let (open, closed) = if q.perfect || q.proper {
            (false, true)
        } else if fibres {
            (false, false)
        } else {
            (q.open, q.closed)
        };
        let quotient_only = q.quotient && !fibres && !open && !closed;
        let mut names = vec!["f#"];
        if quotient_only {
            names.push("hq#");
        } else {
            names.push("hf#");
            if open {
                names.push("ho#");
            }
            if closed {
                names.push("hc#");
            }
            names.push("hs#");
            if fibres {
                names.push("hk#");
            }
        }
        let i = self.premise(ty.clone(), &format!("⟨{}⟩", names.join(", ")));
        let map = format!("f{i}");
        if quotient_only {
            let term = SurjTerm {
                map,
                cont: format!("hq{i}.continuous"),
                surj: format!("hq{i}.surjective"),
                quotient: Some(format!("hq{i}")),
                ..SurjTerm::default()
            };
            return (ty, term);
        }
        let mut term = SurjTerm {
            map,
            cont: format!("hf{i}"),
            surj: format!("hs{i}"),
            open: open.then(|| format!("ho{i}")),
            closed: closed.then(|| format!("hc{i}")),
            ..SurjTerm::default()
        };
        term.quotient = (term.open.as_ref())
            .or(term.closed.as_ref())
            .map(|h| format!("{h}.isQuotientMap hf{i} hs{i}"));
        if q.perfect || q.proper {
            term.compact = Some(format!("hk{i}"));
        } else if q.cell_like {
            term.compact = Some(format!("fun y ↦ (hk{i} y).1"));
            term.connected = Some(format!("fun y ↦ (hk{i} y).2"));
        } else if q.monotone {
            term.connected = Some(format!("hk{i}"));
        } else if q.finite_to_one {
            term.finite = Some(format!("hk{i}"));
        } else if q.light {
            term.disconnected = Some(format!("hk{i}"));
        }
        (ty, term)
    }
}

/// The components of a witness for `map_quals_lean(q)`, or `None` if a qualifier has no proof.
fn surject_witness(t: SurjTerm, q: MapQuals) -> Option<Vec<String>> {
    let q = q.close();
    let mut out = vec![t.map];
    if q.perfect || q.proper {
        out.extend([t.cont, t.closed?, t.surj, t.compact?]);
    } else if q.cell_like {
        out.extend([t.cont, t.surj, format!("fun y ↦ ⟨({}) y, ({}) y⟩", t.compact?, t.connected?)]);
    } else if q.monotone {
        out.extend([t.cont, t.surj, t.connected?]);
    } else if q.finite_to_one {
        out.extend([t.cont, t.surj, t.finite?]);
    } else if q.light {
        out.extend([t.cont, t.surj, t.disconnected?]);
    } else if q.open && q.closed {
        out.extend([t.cont, t.open?, t.closed?, t.surj]);
    } else if q.open {
        out.extend([t.cont, t.open?, t.surj]);
    } else if q.closed {
        out.extend([t.cont, t.closed?, t.surj]);
    } else if q.quotient {
        out.push(t.quotient?);
    } else {
        out.extend([t.cont, t.surj]);
    }
    Some(out)
}

fn embed_witness(t: EmbedTerm, q: EmbedQuals) -> Option<Vec<String>> {
    let mut out = vec![t.map];
    if q.closed {
        out.push(t.closed?);
    }
    if q.open {
        out.push(t.open?);
    }
    if q.is_bare() || (q.dense && !q.closed && !q.open) {
        out.push(t.emb);
    }
    if q.dense {
        out.push(t.dense?);
    }
    Some(out)
}

fn derive(
    goal: String,
    space: &dyn Fn(usize) -> String,
    kb: &KbIndex,
    counter: &mut usize,
    imports: &mut BTreeSet<String>,
    term: impl FnOnce(&mut Builder) -> Option<String>,
) -> Vec<String> {
    let mut b = Builder {
        space,
        kb,
        instances: Vec::new(),
        premises: Vec::new(),
        structural: Vec::new(),
    };
    let term = term(&mut b);
    let mut lines = Vec::new();
    for (ty, map) in &b.structural {
        if map.lean.is_empty() {
            continue;
        }
        if !map.lean_module.is_empty() {
            imports.insert(map.lean_module.clone());
        }
        let mut sig = String::new();
        for guard in &map.guards {
            let (stmt, modules) = match *guard {
                EdgeGuard::Prop { space: s, prop } => {
                    let p = &kb.kb.properties[prop];
                    (prop_lean_at(kb, &p.id, &space(s), true), &p.lean_modules)
                }
                EdgeGuard::Cond { space: s, cond } => {
                    let c = &kb.kb.conditions[cond];
                    (cond_lean_at(kb, &c.id, &space(s)), &c.lean_modules)
                }
            };
            imports.extend(modules.iter().cloned());
            sig.push_str(&format!("({stmt}) → "));
        }
        lines.push(format!("have _edge{counter} : {sig}({ty}) := {}", map.lean));
        *counter += 1;
    }
    let trivial = b.instances.is_empty() && matches!(&b.premises[..], [(ty, _)] if *ty == goal);
    if let (Some(term), false) = (term, trivial) {
        let binders = b.instances.iter().chain(&b.premises);
        let sig: String = binders.clone().map(|(ty, _)| format!("({ty}) → ")).collect();
        let names: Vec<&str> = binders.map(|(_, name)| name.as_str()).collect();
        lines.push(format!("have _edge{counter} : {sig}({goal}) := fun {} ↦ {term}", names.join(" ")));
        *counter += 1;
    }
    lines
}

/// Lean steps deriving the existential statement that a law asks of `edge`. There are none when
/// the statement is asserted as it stands.
pub fn edge_lean_lines(
    edge: &RelEdge,
    space: &dyn Fn(usize) -> String,
    kb: &KbIndex,
    counter: &mut usize,
    imports: &mut BTreeSet<String>,
) -> Vec<String> {
    let goal = edge_statement(edge, space);
    derive(goal, space, kb, counter, imports, |b| {
        let parts = match edge {
            RelEdge::Embeds { edge, req } => embed_witness(b.embed(edge), *req),
            RelEdge::Surjects { edge, req } => surject_witness(b.surject(edge), *req),
        };
        parts.map(|p| format!("⟨{}⟩", p.join(", ")))
    })
}

/// The existential statement that a law asks of `edge`.
pub fn edge_statement(edge: &RelEdge, space: &dyn Fn(usize) -> String) -> String {
    let pred = match edge {
        RelEdge::Embeds { req, .. } => embed_quals_lean(*req),
        RelEdge::Surjects { req, .. } => map_quals_lean(*req),
    };
    exists_map(&space(edge.source()), &space(edge.target()), pred)
}

/// Lean steps deriving `Nonempty (left ≃ₜ right)` for a homeomorphism that is not asserted.
pub fn homeo_lean_lines(
    of: &HomeoSource,
    space: &dyn Fn(usize) -> String,
    kb: &KbIndex,
    counter: &mut usize,
    imports: &mut BTreeSet<String>,
) -> Vec<String> {
    let HomeoSource::ClosedDense(edge) = of else {
        return Vec::new();
    };
    let goal = format!("Nonempty (({}) ≃ₜ ({}))", space(edge.source), space(edge.target));
    derive(goal, space, kb, counter, imports, |b| Some(format!("⟨{}⟩", b.homeo(of))))
}
