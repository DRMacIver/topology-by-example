/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0250.End

/-!
# Admissible rooted continua

For every proper rooted part we ask for a point which can be joined to
its image by a continuum missing the part. Hereditary unicoherence lets
us pass this condition to a larger test by intersecting it with the
continuum where the point was found.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0250

variable {X : Type} [TopologicalSpace X] {a b : X} {C D K L R : Set X} {f : X → X}

/-- A rooted continuum with witnesses avoiding each proper rooted part. -/
structure Adm (f : X → X) (a : X) (C : Set X) : Prop extends Rooted a C where
  /-- Some point can be joined to its image outside the given part. -/
  witness : ∀ ⦃K⦄, Part a C K →
    ∃ x ∈ C, ∃ J, Cont J ∧ x ∈ J ∧ f x ∈ J ∧ Disjoint J K

variable [CompactSpace X]

/-- A witness avoiding the intersection avoids the full test continuum. -/
theorem Adm.escape (h : Adm f a C) (hu : IsHereditarilyUnicoherent X)
    (hk : Cont K) (ha : a ∈ K) (hn : ¬ C ⊆ K) :
    ∃ x ∈ C, ∃ J, Cont J ∧ x ∈ J ∧ f x ∈ J ∧ Disjoint J K := by
  have hi : Part a C (C ∩ K) :=
    ⟨h.toCont.inter hk hu ⟨a, h.mem, ha⟩, ⟨h.mem, ha⟩, inter_subset_left,
      fun he ↦ hn (he.trans inter_subset_right)⟩
  obtain ⟨x, hx, J, hj, hxj, hfj, hd⟩ := h.witness hi
  refine ⟨x, hx, J, hj, hxj, hfj, disjoint_left.mpr ?_⟩
  intro y hy hyk
  obtain ⟨z, hz, hz'⟩ := hj.bridge hu h.toCont hk ⟨a, h.mem, ha⟩ ⟨x, hxj, hx⟩ ⟨y, hy, hyk⟩
  exact hd.notMem_of_mem_left hz hz'

/-- A continuum containing the root and meeting an attached continuum must
contain all of the first continuum when the attachment is at opposite ends. -/
theorem contains_base (hu : IsHereditarilyUnicoherent X)
    (hc : Cont C) (hd : Cont D) (h : (C ∩ D).Nonempty)
    (hspan : ∀ x ∈ C ∩ D, Span a x C) (hk : Cont K) (ha : a ∈ C) (ha' : a ∈ K)
    (hkd : (K ∩ D).Nonempty) : C ⊆ K := by
  obtain ⟨x, hx, hx'⟩ := hk.bridge hu hc hd h ⟨a, ha', ha⟩ hkd
  exact (hspan x hx').least hk ha' hx

/-- Admissibility passes to a union attached at opposite ends. -/
theorem Adm.attach (h : Adm f a C) (hu : IsHereditarilyUnicoherent X)
    (hd : Adm f b D) (hb : b ∈ C) (hs : ∀ x ∈ C ∩ D, Span a x C) :
    Adm f a (C ∪ D) := by
  have hm : (C ∩ D).Nonempty := ⟨b, hb, hd.mem⟩
  have base {K} (hk : Part a (C ∪ D) K) (hn : (K ∩ D).Nonempty) : C ⊆ K :=
    contains_base hu h.toCont hd.toCont hm hs hk.toCont h.mem hk.mem hn
  have proper {K} (hk : Part a (C ∪ D) K) : ¬ D ⊆ K := by
    intro he
    exact hk.proper (union_subset (base hk ⟨b, he hd.mem, hd.mem⟩) he)
  have part {K} (hk : Part a (C ∪ D) K) (hn : (K ∩ D).Nonempty) : Part b D (K ∩ D) :=
    ⟨hk.toCont.inter hd.toCont hu hn, ⟨base hk hn hb, hd.mem⟩, inter_subset_right,
      fun e ↦ proper hk (e.trans inter_subset_left)⟩
  refine ⟨⟨h.toCont.union hd.toCont hm, .inl h.mem, ?_⟩, ?_⟩
  · intro K L hk hl he
    obtain ⟨x, hx, hxk⟩ := not_subset.mp (proper hk)
    obtain ⟨y, hy, hyl⟩ := not_subset.mp (proper hl)
    apply hd.avoid (part hk ⟨y, (he (.inr hy)).resolve_right hyl, hy⟩)
      (part hl ⟨x, (he (.inr hx)).resolve_left hxk, hx⟩)
    intro z hz
    exact (he (.inr hz)).elim (fun hh ↦ .inl ⟨hh, hz⟩) (fun hh ↦ .inr ⟨hh, hz⟩)
  intro K hk
  by_cases hm' : (K ∩ D).Nonempty
  · obtain ⟨x, hx, h'⟩ := hd.escape hu hk.toCont (base hk hm' hb) (proper hk)
    exact ⟨x, .inr hx, h'⟩
  have hn : ¬ C ⊆ K := fun he ↦ hm' ⟨b, he hb, hd.mem⟩
  obtain ⟨x, hx, h'⟩ := h.escape hu hk.toCont hk.mem hn
  exact ⟨x, .inl hx, h'⟩

/-- The closure of an increasing union preserves admissibility. -/
theorem adm_chain (hu : IsHereditarilyUnicoherent X) {𝒞 : Set (Set X)}
    (h : ∀ C ∈ 𝒞, Adm f a C) (hd : IsChain (· ⊆ ·) 𝒞) (hn : 𝒞.Nonempty) :
    Adm f a (closure (⋃₀ 𝒞)) := by
  obtain ⟨C, hc⟩ := hn
  have ha : a ∈ ⋃₀ 𝒞 := mem_sUnion.mpr ⟨C, hc, (h C hc).mem⟩
  have hh : Cont (closure (⋃₀ 𝒞)) := ⟨isClosed_closure, IsConnected.closure ⟨⟨a, ha⟩,
    isPreconnected_sUnion a 𝒞 (fun _ hp ↦ (h _ hp).mem) (fun _ hp ↦ (h _ hp).conn.2)⟩⟩
  have escape {K} (hk : Part a (closure (⋃₀ 𝒞)) K) : ∃ C ∈ 𝒞, ¬ C ⊆ K := by
    by_contra! he
    exact hk.proper (closure_minimal (sUnion_subset he) hk.closed)
  refine ⟨⟨hh, subset_closure ha, ?_⟩, ?_⟩
  · intro K L hk hl he
    obtain ⟨P, hp, hpk⟩ := escape hk
    obtain ⟨Q, hq, hql⟩ := escape hl
    obtain ⟨S, hs, hps, hqs⟩ := hd.directedOn _ hp _ hq
    have hc := h S hs
    have part {K} (hk : Part a (closure (⋃₀ 𝒞)) K) (hn : ¬ S ⊆ K) : Part a S (S ∩ K) :=
      ⟨hc.toCont.inter hk.toCont hu ⟨a, hc.mem, hk.mem⟩, ⟨hc.mem, hk.mem⟩, inter_subset_left,
        fun h' ↦ hn (h'.trans inter_subset_right)⟩
    apply hc.avoid (part hk (fun h' ↦ hpk (hps.trans h'))) (part hl (fun h' ↦ hql (hqs.trans h')))
    intro z hz
    exact (he (subset_closure (mem_sUnion.mpr ⟨S, hs, hz⟩))).elim
      (fun h' ↦ .inl ⟨hz, h'⟩) fun h' ↦ .inr ⟨hz, h'⟩
  intro K hk
  obtain ⟨P, hp, hpk⟩ := escape hk
  obtain ⟨x, hx, h'⟩ := (h P hp).escape hu hk.toCont hk.mem hpk
  exact ⟨x, subset_closure (mem_sUnion.mpr ⟨P, hp, hx⟩), h'⟩

/-- Extend a given admissible continuum maximally within a closed set. -/
theorem maximal_adm (hu : IsHereditarilyUnicoherent X)
    (hr : IsClosed R) (h : Adm f a C) (hc : C ⊆ R) :
    ∃ D, C ⊆ D ∧ Adm f a D ∧ D ⊆ R ∧ ∀ E, Adm f a E → E ⊆ R → D ⊆ E → E ⊆ D := by
  let 𝒞 := {D | Adm f a D ∧ D ⊆ R}
  obtain ⟨D, hd, hmax⟩ := zorn_subset_nonempty 𝒞 (fun c hs hch hn ↦
    ⟨closure (⋃₀ c), ⟨adm_chain hu (fun _ h' ↦ (hs h').1) hch hn,
      closure_minimal (sUnion_subset fun _ h' ↦ (hs h').2) hr⟩,
      fun _ h' ↦ (subset_sUnion_of_mem h').trans subset_closure⟩) C ⟨h, hc⟩
  exact ⟨D, hd, hmax.1.1, hmax.1.2, fun _ he he' ↦ hmax.2 ⟨he, he'⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0250
