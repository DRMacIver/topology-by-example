/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.GeneralAndOrdered
public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
import TopologyByExample.Theorems.TinyBundle004
import TopologyByExample.Theorems.TinyBundle014

/-!
# Failure of preservation of metacompactness by an open compact map

Collapsing clopen convergent sequences gives an open compact-fibre map
between perfectly normal spaces. Its domain is metacompact and scattered
of height at most three, while its range is not metacompact. This gives
negative answers to TBE-OP-1814, TBE-OP-3056 and TBE-OP-4106.

The sequences are indexed by tables of finite sets of queries. A query
can prescribe requirements at the limit of the sequence whenever
infinitely many rows include the query. This allows disjoint closed
sets to be separated while retaining the freedom to realize infinitely
many prescribed finite sets in the different rows of a single table.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open scoped OnePoint

namespace TopologyByExample.OpenProblems.Resolved.OpenCompactTables

open Set Topology TopologicalSpace Opit1MobiOrderedCpMauldin
open Cardinal hiding univ

private abbrev K := OnePoint ℕ
private abbrev Q := Set ℝ
private abbrev Demand := ℝ → Finset Q

/-- A query codes a set of labels and a finite requirement at every label. -/
private def code : Q ≃ Q × Demand := by
  have h : #Demand = #Q := by
    rw [show #Demand = #(ℝ → Finset Q) from rfl, mk_arrow, lift_id, lift_id,
      mk_finset_of_infinite, show #Q = #(Set ℝ) from rfl, mk_set, ← power_mul,
      mul_eq_self (aleph0_le_mk ℝ)]
  apply Classical.choice
  apply Cardinal.eq.mp
  rw [mk_prod, lift_id, lift_id, h, mul_eq_self (aleph0_le_mk Q)]

/-- A row carries a real label and finitely many queries. Rows sharing
a query must agree about the set it codes. -/
private structure Table where
  label : K → ℝ
  req : K → Finset Q
  bound : ℕ
  size : ∀ i, (req i).card ≤ bound
  agree : ∀ i j q, q ∈ req i → q ∈ req j →
    (label i ∈ (code q).1 ↔ label j ∈ (code q).1)
  limit : ∀ q, {i | q ∈ req i}.Infinite → q ∈ req ∞ ∧ (code q).2 (label ∞) ⊆ req ∞

private def hit (t : Table) (r : ℝ) (F : Finset Q) (i : K) : Prop :=
  t.label i = r ∧ F ⊆ t.req i

/-- No finite demands at the principal points prevent a table from
meeting infinitely many of them. -/
private theorem simultaneous (G : Demand) :
    ∃ t : Table, {r | ∃ i, hit t r (G r) i}.Infinite := by
  classical
  have hu : ℵ₁ ≤ #(↥(univ : Set ℝ)) := by
    rw [mk_univ, mk_real]
    exact aleph_one_le_continuum
  obtain ⟨T, _, ht, R, -, hd⟩ :=
    Morita.exists_deltaSystem isRegular_aleph_one aleph0_lt_aleph_one hu G
  let val (a : ℝ) : ℕ × (R → Prop) := ((G a).card, fun q ↦ a ∈ (code q).1)
  have hv : #(ℕ × (R → Prop)) < ℵ₁ := by
    apply lt_of_le_of_lt _ aleph0_lt_aleph_one
    exact mk_le_aleph0
  obtain ⟨v, hv⟩ := Morita.exists_fiber_card_le isRegular_aleph_one ht val hv
  let A := T ∩ val ⁻¹' {v}
  have ha : A.Infinite := fun h ↦
    aleph0_lt_aleph_one.not_ge (hv.trans (le_aleph0_iff_set_countable.mpr h.countable))
  obtain ⟨b, hb⟩ := ha.nonempty
  let L := R ∪ R.biUnion (fun q ↦ (code q).2 b)
  let E (q : Q) := {a ∈ A | q ∈ G a \ R}
  have small (q : Q) : (E q).Subsingleton := by
    intro x hx y hy
    exact by_contra fun h ↦ Finset.disjoint_left.mp (hd hx.1.1 hy.1.1 h) hx.2 hy.2
  have hf : (⋃ q ∈ L, E q).Finite := L.finite_toSet.biUnion fun q _ ↦ (small q).finite
  let e := (ha.sdiff hf).natEmbedding _
  let a : ℕ → ℝ := Subtype.val ∘ e
  have ha' (n : ℕ) := (e n).property
  have hi : Function.Injective a := Subtype.val_injective.comp e.injective
  let l : K → ℝ := fun i ↦ Option.elim i b a
  let F : K → Finset Q := fun i ↦ Option.elim i L (fun n ↦ G (a n))
  have hl (i : K) : l i ∈ A := by
    induction i using OnePoint.rec
    · exact hb
    exact (ha' _).1
  have hmeet (i j : K) (hne : i ≠ j) (q : Q) (hi' : q ∈ F i) (hj : q ∈ F j) :
      q ∈ R := by
    have dis (n : ℕ) (hL : q ∈ L) (hn : q ∈ G (a n)) (h : q ∉ R) : False :=
      (ha' n).2 (mem_iUnion₂.mpr ⟨q, hL, (ha' n).1, Finset.mem_sdiff.mpr ⟨hn, h⟩⟩)
    by_contra h
    induction i using OnePoint.rec <;> induction j using OnePoint.rec
    · exact hne rfl
    · exact dis _ hi' hj h
    · exact dis _ hj hi' h
    · rename_i m n
      exact Finset.disjoint_left.mp (hd (ha' m).1.1 (ha' n).1.1
        (fun e ↦ hne (congrArg OnePoint.some (hi e)))) (Finset.mem_sdiff.mpr ⟨hi', h⟩)
          (Finset.mem_sdiff.mpr ⟨hj, h⟩)
  have hsize (i : K) : (F i).card ≤ max L.card v.1 := by
    induction i using OnePoint.rec
    · exact le_max_left _ _
    rename_i n
    have he := congrArg Prod.fst (show val (a n) = v from (ha' n).1.2)
    exact (show (F n).card = v.1 from he).le.trans (le_max_right _ _)
  have hagree (i j : K) (q : Q) (h : q ∈ F i) (k : q ∈ F j) :
      l i ∈ (code q).1 ↔ l j ∈ (code q).1 := by
    by_cases he : i = j
    · rw [he]
    have hvij : val (l i) = val (l j) :=
      (show val (l i) = v from (hl i).2).trans (show val (l j) = v from (hl j).2).symm
    exact Iff.of_eq (congrFun (congrArg Prod.snd hvij) ⟨q, hmeet i j he q h k⟩)
  have hlim (q : Q) (h : {i | q ∈ F i}.Infinite) :
      q ∈ F ∞ ∧ (code q).2 (l ∞) ⊆ F ∞ := by
    obtain ⟨i, hi, j, hj, he⟩ := h.nontrivial
    have hq := hmeet i j he q hi hj
    exact ⟨Finset.mem_union_left _ hq,
      fun _ ht ↦ Finset.mem_union_right _ (Finset.mem_biUnion.mpr ⟨q, hq, ht⟩)⟩
  refine ⟨⟨l, F, _, hsize, hagree, hlim⟩, (infinite_range_of_injective hi).mono ?_⟩
  rintro _ ⟨n, rfl⟩
  exact ⟨n, rfl, Finset.Subset.refl _⟩

section Spaces

variable {B : Type} (p : K → B)

/-- Each table gives a copy of B. Use the identity on the convergent
sequence in the source and a constant map to a singleton in the target. -/
private inductive Points (p : K → B)
  | principal (r : ℝ)
  | row (t : Table) (x : B)

open Points

private def part (t : Table) (r : ℝ) (F : Finset Q) : Set B :=
  {x | hit t r F ∞ ∨ ∃ i, hit t r F i ∧ p i = x}

private theorem part_hit {t : Table} {r : ℝ} {F : Finset Q} {x : B}
    (hx : x ∈ part p t r F) : ∃ i, hit t r F i := by
  rcases hx with h | ⟨i, hi, -⟩
  · exact ⟨∞, h⟩
  exact ⟨i, hi⟩

private theorem part_mono (t : Table) (r : ℝ) {F G : Finset Q} (h : F ⊆ G) :
    part p t r G ⊆ part p t r F := by
  have e (i : K) (hi : hit t r G i) : hit t r F i := ⟨hi.1, h.trans hi.2⟩
  rintro x (hs | ⟨i, hi, rfl⟩)
  · exact .inl (e ∞ hs)
  exact .inr ⟨i, e i hi, rfl⟩

private theorem large_demand (n : ℕ) :
    ∃ F : Finset Q, ∀ t : Table, t.bound ≤ n → ∀ r : ℝ, part p t r F = ∅ := by
  obtain ⟨F, -, hf⟩ := (infinite_univ (α := Q)).exists_subset_card_eq (n + 1)
  refine ⟨F, fun t ht r ↦ eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_⟩
  obtain ⟨i, hi⟩ := part_hit p hx
  exact Nat.not_succ_le_self n
    (hf.ge.trans ((Finset.card_le_card hi.2).trans ((t.size i).trans ht)))

variable [TopologicalSpace B]

private instance : TopologicalSpace (Points p) where
  IsOpen U := (∀ t, IsOpen (row t ⁻¹' U)) ∧
    ∀ r, principal r ∈ U → ∃ F : Finset Q, ∀ t, part p t r F ⊆ row t ⁻¹' U
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ _ ↦ ⟨∅, fun _ _ _ ↦ trivial⟩⟩
  isOpen_inter _ _ hu hv := by
    refine ⟨fun t ↦ (hu.1 t).inter (hv.1 t), ?_⟩
    rintro r ⟨hr, hs⟩
    obtain ⟨F, hf⟩ := hu.2 r hr
    obtain ⟨G, hg⟩ := hv.2 r hs
    exact ⟨F ∪ G, fun t _ hx ↦ ⟨hf t (part_mono p _ _ Finset.subset_union_left hx),
      hg t (part_mono p _ _ Finset.subset_union_right hx)⟩⟩
  isOpen_sUnion S hs := by
    refine ⟨fun t ↦ ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs _ hu).1 t
    intro r hr
    obtain ⟨U, hu, h⟩ := mem_sUnion.mp hr
    obtain ⟨F, hf⟩ := (hs _ hu).2 r h
    exact ⟨F, fun t _ hx ↦ mem_sUnion_of_mem (hf t hx) hu⟩

private theorem open_iff {U : Set (Points p)} :
    IsOpen U ↔ (∀ t, IsOpen (row t ⁻¹' U)) ∧
      ∀ r, principal r ∈ U → ∃ F : Finset Q, ∀ t, part p t r F ⊆ row t ⁻¹' U :=
  Iff.rfl

private theorem row_continuous (t : Table) : Continuous (row (p := p) t) :=
  continuous_def.mpr fun _ h ↦ ((open_iff p).mp h).1 t

private theorem row_open (t : Table) : IsOpenMap (row (p := p) t) := by
  intro U hu
  apply (open_iff p).mpr
  refine ⟨fun t' ↦ ?_, ?_⟩
  · by_cases h : t' = t
    · subst t'
      have hi : Function.Injective (row (p := p) t) := fun _ _ e ↦ (row.inj e).2
      rwa [preimage_image_eq _ hi]
    have he : row t' ⁻¹' (row (p := p) t '' U) = ∅ := by
      apply eq_empty_iff_forall_notMem.mpr
      rintro _ ⟨_, -, e⟩
      exact h (row.inj e).1.symm
    rw [he]
    exact isOpen_empty
  rintro _ ⟨_, -, e⟩
  exact nomatch e

/-- A basic neighbourhood contains only one principal point. -/
private def basic (r : ℝ) (F : Finset Q) : Set (Points p) :=
  {z | match z with
    | .principal s => s = r
    | .row t x => x ∈ part p t r F}

private theorem open_basic (hp : IsOpenMap p) (r : ℝ) (F : Finset Q) :
    IsOpen (basic p r F) := by
  apply (open_iff p).mpr
  refine ⟨fun t ↦ ?_, fun s hs ↦ ?_⟩
  · change IsOpen (part p t r F)
    by_cases h : hit t r F ∞
    · rw [show part p t r F = univ from eq_univ_of_forall fun _ ↦ Or.inl h]
      exact isOpen_univ
    have he : part p t r F = p '' {i | hit t r F i} := by
      ext x
      exact or_iff_right h
    rw [he]
    exact hp _ ((OnePoint.isOpen_iff_of_notMem h).mpr (isOpen_discrete _))
  obtain rfl : s = r := hs
  exact ⟨F, fun _ ↦ Subset.rfl⟩

private instance t1 [T1Space B] : T1Space (Points p) where
  t1 z := by
    apply isOpen_compl_iff.mp
    apply (open_iff p).mpr
    cases z with
    | principal r =>
      have h (t : Table) : row t ⁻¹' ({principal (p := p) r}ᶜ) = univ :=
        eq_univ_of_forall fun y e ↦ nomatch (show row (p := p) t y = principal r from e)
      exact ⟨fun t ↦ by rw [h]; exact isOpen_univ,
        fun _ _ ↦ ⟨∅, fun t ↦ by rw [h]; exact subset_univ _⟩⟩
    | row t x =>
      refine ⟨fun s ↦ ?_, ?_⟩
      · change IsOpen {y : B | row (p := p) s y ≠ row t x}
        by_cases h : s = t
        · subst s
          simp only [ne_eq, row.injEq, true_and]
          exact (isClosed_singleton (x := x)).isOpen_compl
        simp [h]
      obtain ⟨F, hf⟩ := large_demand p t.bound
      intro r _
      refine ⟨F, fun s y hy h ↦ ?_⟩
      obtain ⟨rfl, rfl⟩ := row.inj (show row (p := p) s y = row t x from h)
      rw [hf _ le_rfl] at hy
      exact hy

/-- Bounded rows with a fixed second coordinate form a closed discrete
stratum. Sorting the nonprincipal points into these strata gives Gδ sets. -/
private theorem gdelta [T1Space B] [Countable B] (S : Set (Points p)) : IsGδ S := by
  let U := {x : Points p | ∀ r, x = principal r → x ∈ S}
  let V (n : ℕ) (y : B) :=
    {x : Points p | ∀ t, t.bound ≤ n → x = row t y → x ∈ S}
  have hu : IsOpen U := by
    have h (t : Table) : row t ⁻¹' U = univ :=
      eq_univ_of_forall fun _ _ e ↦ nomatch e
    exact (open_iff p).mpr ⟨fun t ↦ by rw [h]; exact isOpen_univ,
      fun _ _ ↦ ⟨∅, fun t ↦ by rw [h]; exact subset_univ _⟩⟩
  have hv (n : ℕ) (y : B) : IsOpen (V n y) := by
    apply (open_iff p).mpr
    refine ⟨fun t ↦ ?_, ?_⟩
    · apply isOpen_iff_forall_mem_open.mpr
      intro x hx
      by_cases h : y ∈ row t ⁻¹' V n y
      · refine ⟨univ, ?_, isOpen_univ, trivial⟩
        intro z _ s hs he
        obtain ⟨rfl, rfl⟩ := row.inj he
        exact h _ hs rfl
      · refine ⟨{y}ᶜ, ?_, isClosed_singleton.isOpen_compl, fun e ↦ h (e ▸ hx)⟩
        intro z hz s _ he
        exact (hz (row.inj he).2).elim
    obtain ⟨F, hf⟩ := large_demand p n
    intro r _
    refine ⟨F, fun t x hx s hs he ↦ ?_⟩
    obtain ⟨rfl, rfl⟩ := row.inj he
    rw [hf _ hs] at hx
    exact hx.elim
  have he : S = U ∩ ⋂ n, ⋂ y, V n y := by
    ext x
    refine ⟨fun h ↦ ⟨fun _ _ ↦ h, mem_iInter₂.mpr fun _ _ _ _ _ ↦ h⟩, ?_⟩
    rintro ⟨h, k⟩
    cases x with
    | principal r => exact h r rfl
    | row t x => exact mem_iInter₂.mp k t.bound x t le_rfl rfl
  rw [he]
  exact hu.isGδ.inter (IsGδ.iInter fun n ↦ IsGδ.iInter_of_isOpen (hv n))

end Spaces

namespace Separation

open Points

variable {B : Type} (p : K → B)

/-- Union of the required parts of one table for a family of principal points. -/
private def traces (t : Table) (A : Set ℝ) (G : Demand) (q : Q) : Set B :=
  {x | ∃ r ∈ A, x ∈ part p t r (insert q (G r))}

/-- An infinite union of selected rows makes the limit row satisfy
the original demands for one of the selected labels. -/
private theorem trigger {t : Table} {A : Set ℝ} {G : Demand} {q : Q}
    (hg : (code q).2 = G) (ha : A = (code q).1 ∨ A = (code q).1ᶜ)
    (h : (traces p t A G q).Infinite) : ∃ r ∈ A, hit t r (G r) ∞ := by
  by_contra! hn
  have hq : {i | q ∈ t.req i}.Infinite := by
    intro hf
    apply h
    apply (Set.Finite.image p hf).subset
    rintro x ⟨r, hr, he | ⟨i, hi, hix⟩⟩
    · exact (hn r hr ⟨he.1, (Finset.subset_insert _ _).trans he.2⟩).elim
    exact ⟨i, hi.2 (Finset.mem_insert_self _ _), hix⟩
  obtain ⟨hinf, hG⟩ := t.limit _ hq
  obtain ⟨x, r, hr, hx⟩ := h.nonempty
  obtain ⟨i, hi⟩ := part_hit p hx
  have ha' := t.agree i ∞ q (hi.2 (Finset.mem_insert_self _ _)) hinf
  rw [hi.1] at ha'
  apply hn (t.label ∞) _ ⟨rfl, hg ▸ hG⟩
  rcases ha with he | he
  · rwa [he, ← ha', ← he]
  rw [he] at hr ⊢
  exact mt ha'.mpr hr

variable [TopologicalSpace B]

private theorem trace_disjoint [T1Space B] {C : Set (Points p)} {A : Set ℝ}
    {G : Demand} {q : Q} (hg : (code q).2 = G)
    (ha : A = (code q).1 ∨ A = (code q).1ᶜ)
    (havoid : ∀ r ∈ A, ∀ t, part p t r (G r) ⊆ row t ⁻¹' Cᶜ) (t : Table) :
    Disjoint (closure (traces p t A G q)) (row t ⁻¹' C) := by
  rcases (traces p t A G q).finite_or_infinite with h | h
  · rw [h.isClosed.closure_eq]
    apply disjoint_left.mpr
    rintro x ⟨r, hr, hx⟩
    exact havoid r hr _ (part_mono p _ _ (Finset.subset_insert _ _) hx)
  obtain ⟨r, hr, h⟩ := trigger p hg ha h
  exact disjoint_left.mpr fun x _ ↦ havoid r hr t (show x ∈ part p t r (G r) from Or.inl h)

private theorem separate_traces (t : Table) (G : Demand) (q : Q) :
    Disjoint (closure (traces p t (code q).1 G q)) (closure (traces p t (code q).1ᶜ G q)) := by
  by_cases h : (traces p t (code q).1 G q).Nonempty
  · obtain ⟨_, r, hr, hx⟩ := h
    obtain ⟨i, hi⟩ := part_hit p hx
    have he : traces p t (code q).1ᶜ G q = ∅ := by
      apply eq_empty_iff_forall_notMem.mpr
      rintro _ ⟨s, hs, hy⟩
      obtain ⟨j, hj⟩ := part_hit p hy
      have e := t.agree i j q (hi.2 (Finset.mem_insert_self _ _))
        (hj.2 (Finset.mem_insert_self _ _))
      rw [hi.1, hj.1] at e
      exact hs (e.mp hr)
    simp [he]
  simp [not_nonempty_iff_eq_empty.mp h]

private def assemble (A : Set ℝ) (U : Table → Set B) : Set (Points p) :=
  {z | match z with
    | .principal r => r ∈ A
    | .row t x => x ∈ U t}

private theorem assemble_open (A : Set ℝ) (G : Demand) (q : Q) (U : Table → Set B)
    (hu : ∀ t, IsOpen (U t)) (he : ∀ t, traces p t A G q ⊆ U t) :
    IsOpen (assemble p A U) := by
  refine (open_iff p).mpr ⟨hu, fun r hr ↦ ⟨insert q (G r), ?_⟩⟩
  exact fun t _ hx ↦ he t ⟨r, hr, hx⟩

/-- Partition the labels between the two sides, then use one common
query to obtain simultaneous separation across all tables. -/
private theorem normal [T1Space B] [NormalSpace B] : NormalSpace (Points p) := by
  constructor
  intro C D hc hd hcd
  let A := principal ⁻¹' C
  have need (r : ℝ) : ∃ F : Finset Q,
      (r ∈ A → ∀ t, part p t r F ⊆ row t ⁻¹' Dᶜ) ∧
      (r ∈ Aᶜ → ∀ t, part p t r F ⊆ row t ⁻¹' Cᶜ) := by
    by_cases h : r ∈ A
    · obtain ⟨F, hf⟩ := ((open_iff p).mp hd.isOpen_compl).2 r (disjoint_left.mp hcd h)
      exact ⟨F, fun _ ↦ hf, fun hr ↦ (hr h).elim⟩
    obtain ⟨F, hf⟩ := ((open_iff p).mp hc.isOpen_compl).2 r h
    exact ⟨F, fun hr ↦ (h hr).elim, fun _ ↦ hf⟩
  choose G hg hg' using need
  let q := code.symm (A, G)
  have hq : code q = (A, G) := code.apply_symm_apply _
  have he : (code q).1 = A := congrArg Prod.fst hq
  have he' : (code q).2 = G := congrArg Prod.snd hq
  have sep (t : Table) :
      SeparatedNhds ((row t ⁻¹' C) ∪ closure (traces p t A G q))
        ((row t ⁻¹' D) ∪ closure (traces p t Aᶜ G q)) := by
    apply normal_separation ((hc.preimage (row_continuous p t)).union isClosed_closure)
      ((hd.preimage (row_continuous p t)).union isClosed_closure)
    rw [disjoint_union_left, disjoint_union_right, disjoint_union_right]
    have h := separate_traces p t G q
    rw [he] at h
    exact ⟨⟨hcd.preimage _, (trace_disjoint p he'
      (Or.inr (by rw [he])) hg' t).symm⟩,
      trace_disjoint p he' (Or.inl he.symm) hg t, h⟩
  choose U V hu hv hU hV hdis using sep
  refine ⟨_, _, assemble_open p A G q U hu (fun t _ h ↦ hU t (Or.inr (subset_closure h))),
    assemble_open p Aᶜ G q V hv (fun t _ h ↦ hV t (Or.inr (subset_closure h))), ?_, ?_,
    disjoint_left.mpr ?_⟩
  · rintro (r | ⟨t, x⟩) hx
    · exact hx
    exact hU _ (Or.inl hx)
  · rintro (r | ⟨t, x⟩) hx
    · exact disjoint_right.mp hcd hx
    exact hV _ (Or.inl hx)
  rintro (r | ⟨t, x⟩) h k
  · exact k h
  exact disjoint_left.mp (hdis t) h k

private theorem perfect [T1Space B] [NormalSpace B] [Countable B] :
    PerfectlyNormalSpace (Points p) := by
  have := normal p
  exact ⟨fun {_} _ ↦ gdelta p _⟩

end Separation

open Points

private abbrev X := Points (id : K → K)
private abbrev Y := Points (fun _ : K ↦ ())

private instance countable_rows : Countable K := inferInstanceAs (Countable (Option ℕ))

private instance perfect_x : PerfectlyNormalSpace X := Separation.perfect _
private instance perfect_y : PerfectlyNormalSpace Y := Separation.perfect _

section Source

private theorem isolated {i : K} (hi : i ≠ ∞) (t : Table) :
    IsOpen ({row t i} : Set X) := by
  rw [← image_singleton]
  exact row_open _ _ _ ((OnePoint.isOpen_iff_of_notMem (Ne.symm hi)).mpr (isOpen_discrete _))

open Classical in
private def assigned : X → Set X
  | .principal r => basic id r ∅
  | .row t i => if i = ∞ then range (row t) else {row t i}

private theorem assigned_open (x : X) : IsOpen (assigned x) := by
  cases x with
  | principal r => exact open_basic _ IsOpenMap.id _ _
  | row t i =>
    dsimp only [assigned]
    split_ifs with hi
    · exact (row_open _ _).isOpen_range
    exact isolated hi t

private theorem assigned_mem (x : X) : x ∈ assigned x := by
  cases x with
  | principal r => exact rfl
  | row t i =>
    dsimp only [assigned]
    split_ifs
    · exact mem_range_self _
    exact rfl

/-- At most two principal neighbourhoods can contain any given row. -/
private theorem assigned_finite (x : X) : {z | x ∈ assigned z}.Finite := by
  cases x with
  | principal r =>
    apply (finite_singleton (principal (p := id) r : X)).subset
    rintro (s | ⟨t, i⟩) hs
    · exact congrArg principal (show r = s from hs).symm
    simp only [Set.mem_ofPred_eq, assigned] at hs
    split_ifs at hs
    · obtain ⟨_, h⟩ := hs
      exact nomatch h
    exact nomatch (show principal r = row (p := id) t i from hs)
  | row t x =>
    let Z : Set X := {principal (t.label ∞), principal (t.label x), row t ∞, row t x}
    have hz : Z.Finite := by simp [Z]
    apply hz.subset
    rintro (s | ⟨w, i⟩) hs
    · rcases (show x ∈ part id t s ∅ from hs) with h | ⟨j, h, hj⟩
      · simp [Z, h.1]
      obtain rfl : j = x := hj
      simp [Z, h.1]
    simp only [Set.mem_ofPred_eq, assigned] at hs
    split_ifs at hs with h
    · obtain ⟨y, e⟩ := hs
      obtain ⟨rfl, rfl⟩ := row.inj e
      simp [Z, h]
    obtain ⟨rfl, rfl⟩ := row.inj (show row (p := id) t x = row w i from hs)
    simp [Z]

private theorem metacompact : MetacompactSpace X :=
  metacompactSpace_of_closed_image_of_pointFinite_neighbourhoods id (fun _ h ↦ by simpa using h)
    Function.surjective_id assigned assigned_open assigned_mem assigned_finite

private theorem height : iteratedDerivedSet (univ : Set X) (3 : Ordinal.{0}) = ∅ := by
  let I := (univ : Set X)
  have first (t : Table) (i : K) (hi : row t i ∈ relDerivedSet I) : i = ∞ := by
    by_contra h
    obtain ⟨y, ⟨hy, -⟩, hn⟩ := accPt_iff_nhds.mp hi.1 _
      ((isolated h t).mem_nhds (mem_singleton _))
    exact hn hy
  have second {x : X} (hx : x ∈ relDerivedSet (relDerivedSet I)) : x ∈ range principal := by
    cases x with
    | principal r => exact mem_range_self _
    | row t i =>
      obtain ⟨y, ⟨⟨j, rfl⟩, hy⟩, hn⟩ := accPt_iff_nhds.mp hx.1 _
        ((row_open id t).isOpen_range.mem_nhds (mem_range_self i))
      exact (hn (congrArg (row t) ((first _ _ hy).trans (first _ _ hx.2).symm))).elim
  rw [show (3 : Ordinal.{0}) = 0 + 1 + 1 + 1 by norm_num, iteratedDerivedSet_succ,
    iteratedDerivedSet_succ, iteratedDerivedSet_succ, iteratedDerivedSet_zero]
  apply eq_empty_iff_forall_notMem.mpr
  intro x hx
  obtain ⟨r, rfl⟩ := second hx.2
  obtain ⟨y, ⟨hy, h⟩, hn⟩ := accPt_iff_nhds.mp hx.1 _
    ((open_basic id IsOpenMap.id r ∅).mem_nhds (show principal r ∈ basic id r ∅ by rfl))
  obtain ⟨s, rfl⟩ := second h
  exact hn (congrArg principal (show s = r from hy))

private theorem scattered : ScatteredSpace X := by
  constructor
  intro S hs
  rw [← iteratedDerivedSet_constant_iff_preperfect.mp hs 3]
  exact eq_empty_of_subset_empty ((iteratedDerivedSet_mono (subset_univ S) 3).trans height.le)

end Source

section Target

private theorem basic_y (r : ℝ) (F : Finset Q) : IsOpen (basic (fun _ : K ↦ ()) r F) :=
  open_basic _ (fun _ _ ↦ isOpen_discrete _) _ _

/-- A point-finite refinement of the one-principal cover would contradict
simultaneous realization of the finite demands. -/
private theorem not_metacompact : ¬ MetacompactSpace Y := by
  intro h
  let U := {u : Set Y | IsOpen u ∧ (principal ⁻¹' u).Subsingleton}
  have hc : ⋃₀ U = univ := by
    apply eq_univ_of_forall
    rintro (r | ⟨t, x⟩)
    · exact mem_sUnion.mpr ⟨_, ⟨basic_y r ∅, fun a ha b hb ↦
        (show a = r from ha).trans (show b = r from hb).symm⟩, rfl⟩
    refine mem_sUnion.mpr ⟨_, ⟨(row_open _ t).isOpen_range, ?_⟩, mem_range_self x⟩
    rintro _ ⟨_, e⟩
    exact nomatch e
  obtain ⟨V, ho, he, hf, hu⟩ := h.pointFinite_refinement U (fun _ h ↦ h.1) hc
  have pick (r : ℝ) : ∃ v : V, principal r ∈ v.val := by
    obtain ⟨v, hv, hr⟩ := mem_sUnion.mp (he.ge (mem_univ (principal r)))
    exact ⟨⟨v, hv⟩, hr⟩
  choose v hv using pick
  have hi : Function.Injective v := by
    intro a b e
    obtain ⟨u, hu, hs⟩ := hu _ (v b).property
    exact hu.2 (hs (e ▸ hv a)) (hs (hv b))
  choose G hg using fun r ↦ ((open_iff _).mp (ho _ (v r).property)).2 _ (hv r)
  obtain ⟨t, ht⟩ := simultaneous G
  apply ht
  apply ((hf (row t ())).preimage hi.injOn).subset
  rintro r ⟨i, h⟩
  exact hg r t (show () ∈ part (fun _ ↦ ()) t r (G r) from Or.inr ⟨i, h, rfl⟩)

end Target

/-- Collapse each clopen convergent sequence to one isolated point. -/
private def collapse : X → Y
  | .principal r => .principal r
  | .row t _ => .row t ()

private theorem continuous_collapse : Continuous collapse := by
  apply continuous_def.mpr
  intro U hu
  apply (open_iff _).mpr
  refine ⟨fun t ↦ ?_, fun r hr ↦ ?_⟩
  · change IsOpen ((fun _ : K ↦ row (p := fun _ : K ↦ ()) t ()) ⁻¹' U)
    exact hu.preimage continuous_const
  obtain ⟨F, hf⟩ := ((open_iff _).mp hu).2 r hr
  refine ⟨F, fun t x hx ↦ ?_⟩
  obtain ⟨i, hi⟩ := part_hit _ hx
  exact hf t (show () ∈ part (fun _ ↦ ()) t r F from Or.inr ⟨i, hi, rfl⟩)

private theorem open_collapse : IsOpenMap collapse := by
  intro U hu
  apply (open_iff _).mpr
  refine ⟨fun _ ↦ isOpen_discrete _, fun r hr ↦ ?_⟩
  have hr' : principal r ∈ U := by
    obtain ⟨x, hx, e⟩ := hr
    cases x with
    | principal s =>
      obtain rfl := principal.inj e
      exact hx
    | row t x => exact nomatch e
  obtain ⟨F, hf⟩ := ((open_iff _).mp hu).2 r hr'
  refine ⟨F, fun t x hx ↦ ?_⟩
  obtain ⟨i, hi⟩ := part_hit _ hx
  exact ⟨row t i, hf t (show i ∈ part id t r F from Or.inr ⟨i, hi, rfl⟩), rfl⟩

private theorem compact_collapse (y : Y) : IsCompact (collapse ⁻¹' {y}) := by
  cases y with
  | principal r =>
    have he : collapse ⁻¹' {principal r} = {principal r} := by
      ext x
      cases x <;> simp [collapse]
    rw [he]
    exact isCompact_singleton
  | row t x =>
    have he : collapse ⁻¹' {row t x} = range (row (p := id) t : K → X) := by
      ext z
      cases z <;> simp [collapse, eq_comm]
    rw [he]
    exact isCompact_range (row_continuous _ _)

private theorem open_bicompact : IsOpenBicompactMap collapse := by
  refine ⟨continuous_collapse, open_collapse, ?_, fun y ↦ ⟨compact_collapse y, inferInstance⟩⟩
  rintro (r | ⟨t, x⟩)
  · exact ⟨principal r, rfl⟩
  exact ⟨row t ∞, rfl⟩

/-- TBE-OP-1814. Both spaces are perfectly normal. -/
public theorem op1814 : ¬ MobiOpenCompactPerfectlyNormalPreservesMetacompact :=
  fun h ↦ not_metacompact (h X Y inferInstance inferInstance metacompact
    inferInstance inferInstance collapse open_bicompact)

/-- TBE-OP-3056. The same map witnesses failure with the normality assumptions. -/
public theorem op3056 : ¬ GeneralAndOrdered.MobiOpenCompactPreservesMetacompactness :=
  fun h ↦ not_metacompact (h X Y inferInstance inferInstance inferInstance inferInstance
    metacompact collapse continuous_collapse open_collapse open_bicompact.2.2.1 compact_collapse)

/-- TBE-OP-4106. The source has Cantor–Bendixson height at most three. -/
public theorem op4106 : ¬ MobiOpenCompactHeight3ScatteredPreservesMetacompact :=
  fun h ↦ not_metacompact (h X Y inferInstance inferInstance metacompact scattered height
    inferInstance inferInstance collapse open_bicompact)

end TopologyByExample.OpenProblems.Resolved.OpenCompactTables
