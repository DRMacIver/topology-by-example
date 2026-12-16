/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.DowkerInterval
import Mathlib.Topology.Metrizable.Uniformity
import Mathlib.Topology.EMetricSpace.Paracompact

/-!
# Collectionwise normality and countable paracompactness of proximal spaces

Following Bell's game argument, split an open set along a locally finite cover
whose elements have small closures for the current entourage. Continue as long
as the closure meets two different members of a discrete family. Failure of
coverage or of local finiteness at a point would provide a play with that
point in every ball and no limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Filter Set Topology TopologicalSpace UniformSpace
open scoped Uniformity SetRel

namespace TopologyByExample.ProximalSpace

private theorem countable_coarsening {X : Type*} [u : UniformSpace X]
    {D : Set (X × X)} (hd : D ∈ 𝓤 X) :
    ∃ v : UniformSpace X, u ≤ v ∧ IsCountablyGenerated (𝓤[v]) ∧ D ∈ 𝓤[v] := by
  classical
  choose f hf hs hc using (@comp_symm_mem_uniformity_sets X u)
  let E : ℕ → (𝓤 X).sets := Nat.rec ⟨D, hd⟩ (fun _ a ↦ ⟨f a.property, hf a.property⟩)
  let B (n : ℕ) := (E (n + 1)).val
  have hb (n : ℕ) : B n ∈ 𝓤 X := (E (n + 1)).property
  have sub (n : ℕ) : B n ⊆ (E n).val :=
    fun p hp ↦ hc (E n).property ⟨p.2, hp, refl_mem_uniformity (hb n)⟩
  have ha : Antitone B := antitone_nat_of_succ_le fun n ↦ sub (n + 1)
  have base := hasBasis_iInf_principal ha.directed_ge
  let core := UniformSpace.Core.mk' (⨅ n, 𝓟 (B n))
    (fun _ h x ↦ by
      obtain ⟨n, -, hn⟩ := base.mem_iff.mp h
      exact hn (refl_mem_uniformity (hb n)))
    (fun _ h ↦ by
      obtain ⟨n, -, hn⟩ := base.mem_iff.mp h
      have : SetRel.IsSymm (B n) := hs (E n).property
      exact base.mem_iff.mpr ⟨n, trivial, fun p hp ↦ hn (SetRel.symm _ hp)⟩)
    (fun _ h ↦ by
      obtain ⟨n, -, hn⟩ := base.mem_iff.mp h
      exact ⟨B (n + 1), base.mem_iff.mpr ⟨n + 1, trivial, Subset.rfl⟩,
        (hc (E (n + 1)).property).trans hn⟩)
  exact ⟨.ofCore core, show 𝓤 X ≤ ⨅ n, 𝓟 (B n) from le_iInf fun n ↦ le_principal_iff.mpr
    (hb n), base.isCountablyGenerated, base.mem_iff.mpr ⟨0, trivial, sub 0⟩⟩

private theorem small_cover_aux {X : Type*} [u : UniformSpace X] [IsCountablyGenerated (𝓤 X)]
    {D : Set (X × X)} (hd : D ∈ 𝓤 X) :
    ∃ V : X → Set X, (∀ i, IsOpen (V i)) ∧ (⋃ i, V i) = univ ∧ LocallyFinite V ∧
      ∀ i, ∀ x ∈ closure (V i), ∀ y ∈ closure (V i), (x, y) ∈ D := by
  let _ := UniformSpace.pseudoMetricSpace X
  obtain ⟨B, hb, hsym, hbb⟩ := comp_symm_mem_uniformity_sets hd
  obtain ⟨A, ⟨ha, hac⟩, hab⟩ := uniformity_hasBasis_closed.mem_iff.mp hb
  let U (x : X) := interior {y | (y, x) ∈ A}
  obtain ⟨V, hv, hcov, hfin, hsub⟩ := precise_refinement U (fun _ ↦ isOpen_interior)
    (iUnion_eq_univ_iff.mpr fun x ↦ ⟨x, mem_interior_iff_mem_nhds.mpr
      (SetRel.ball_mem_nhds x ha)⟩)
  refine ⟨V, hv, hcov, hfin, fun i x hx y hy ↦ ?_⟩
  have hcl : closure (V i) ⊆ {z | (z, i) ∈ A} :=
    closure_minimal ((hsub i).trans interior_subset)
      (hac.preimage (continuous_id.prodMk continuous_const))
  exact hbb ⟨i, hab (hcl hx), SetRel.symm _ (hab (hcl hy))⟩

/-- Every entourage admits a locally finite open cover with small closures. -/
theorem small_cover {X : Type*} [u : UniformSpace X] {D : Set (X × X)} (hd : D ∈ 𝓤 X) :
    ∃ V : X → Set X, (∀ i, IsOpen (V i)) ∧ (⋃ i, V i) = univ ∧ LocallyFinite V ∧
      ∀ i, ∀ x ∈ closure (V i), ∀ y ∈ closure (V i), (x, y) ∈ D := by
  obtain ⟨v, hle, hc, hD⟩ := countable_coarsening hd
  obtain ⟨V, ho, hV, hf, hs⟩ := @small_cover_aux X v hc D hD
  have hl := UniformSpace.toTopologicalSpace_mono hle
  refine ⟨V, fun i ↦ (ho i).mono hl, hV, fun x ↦ ?_, fun i x hx y hy ↦ ?_⟩
  · obtain ⟨W, hw, h⟩ := hf x
    exact ⟨W, UniformSpace.to_nhds_mono hle x hw, h⟩
  · have hsub : closure[u.toTopologicalSpace] (V i) ⊆ closure[v.toTopologicalSpace] (V i) :=
      closure.mono hl
    exact hs i _ (hsub hx) _ (hsub hy)

variable {X : Type*} [TopologicalSpace X]

private structure Splitting (X : Type*) [TopologicalSpace X] where
  cells : ℕ → (ℕ → X) → X → Set X
  stop : Set X → Prop
  pick : X → Set X → X
  op : ∀ n t i, IsOpen (cells n t i)
  cover : ∀ n t, ⋃ i, cells n t i = univ
  finite : ∀ n t, LocallyFinite (cells n t)

namespace Splitting


private def advance (T : Splitting X) (n : ℕ) (t : ℕ → X) (V : Set X) : ℕ → X :=
  Function.update t n (T.pick (t (n - 1)) V)

private inductive Leaf (T : Splitting X) : ℕ → (ℕ → X) → Set X → Set X → Prop
  | done {n t U i} (h : T.stop (U ∩ T.cells n t i)) :
    Leaf T n t U (U ∩ T.cells n t i)
  | next {n t U i L} (h : ¬T.stop (U ∩ T.cells n t i))
    (hl : Leaf T (n + 1) (T.advance n t (U ∩ T.cells n t i)) (U ∩ T.cells n t i) L) :
    Leaf T n t U L

private theorem leaf_spec (T : Splitting X) {n : ℕ} {t : ℕ → X} {U L : Set X}
    (hl : T.Leaf n t U L) (hu : IsOpen U) :
    L ⊆ U ∧ IsOpen L ∧ T.stop L := by
  induction hl with
  | done h => exact ⟨inter_subset_left, hu.inter (T.op _ _ _), h⟩
  | next _ _ ih =>
    obtain ⟨hh, h⟩ := ih (hu.inter (T.op _ _ _))
    exact ⟨hh.trans inter_subset_left, h⟩

private def Good (T : Splitting X) (z : X) (n : ℕ) (t : ℕ → X) (U : Set X) : Prop :=
  (z ∈ U → ∃ L, T.Leaf n t U L ∧ z ∈ L) ∧
    ∃ W ∈ 𝓝 z, {L | T.Leaf n t U L ∧ (L ∩ W).Nonempty}.Finite

private theorem outside (T : Splitting X) {z : X} {n : ℕ} {t : ℕ → X} {U : Set X}
    (hu : IsOpen U) (hz : z ∉ closure U) :
    T.Good z n t U := by
  refine ⟨fun h ↦ (hz (subset_closure h)).elim, (closure U)ᶜ,
    isClosed_closure.isOpen_compl.mem_nhds hz, finite_empty.subset ?_⟩
  rintro L ⟨h, x, hx, hx'⟩
  exact (hx' (subset_closure ((T.leaf_spec h hu).1 hx))).elim

private theorem descend (T : Splitting X) {z : X} {n : ℕ} {t : ℕ → X} {U : Set X}
    (hu : IsOpen U) (hb : ¬T.Good z n t U) :
    ∃ i : X, let V := U ∩ T.cells n t i
         ¬T.stop V ∧ z ∈ closure V ∧ ¬T.Good z (n + 1) (T.advance n t V) V := by
  classical
  let V (i : X) := U ∩ T.cells n t i
  let t' (i : X) := T.advance n t (V i)
  by_contra hn
  have below (i : X) (hi : ¬T.stop (V i)) : T.Good z (n + 1) (t' i) (V i) := by
    by_cases hz : z ∈ closure (V i)
    · exact by_contra fun hg ↦ hn ⟨i, hi, hz, hg⟩
    exact T.outside (hu.inter (T.op _ _ _)) hz
  apply hb
  constructor
  · intro hz
    obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp (T.cover n t) z
    by_cases h : T.stop (V i)
    · exact ⟨_, .done h, hz, hi⟩
    obtain ⟨L, hl, he⟩ := (below i h).1 ⟨hz, hi⟩
    exact ⟨L, .next h hl, he⟩
  · obtain ⟨W, hw, hwf⟩ := T.finite n t z
    let I := {i | (T.cells n t i ∩ W).Nonempty}
    let children (i : X) := {L | ¬T.stop (V i) ∧ T.Leaf (n + 1) (t' i) (V i) L}
    have aux (i : X) : ∃ N ∈ 𝓝 z, {L ∈ children i | (L ∩ N).Nonempty}.Finite := by
      by_cases h : T.stop (V i)
      · exact ⟨univ, univ_mem, finite_empty.subset fun L hl ↦ (hl.1.1 h).elim⟩
      obtain ⟨N, hn', hf⟩ := (below i h).2
      exact ⟨N, hn', hf.subset fun L hl ↦ ⟨hl.1.2, hl.2⟩⟩
    choose N hN hfin using aux
    refine ⟨W ∩ ⋂ i ∈ I, N i, inter_mem hw ((biInter_mem hwf).mpr fun i _ ↦ hN i),
      ((hwf.image V).union (hwf.biUnion fun i _ ↦ hfin i)).subset ?_⟩
    rintro L ⟨hl, y, hy, hyW, hyN⟩
    cases hl with
    | @done _ _ _ i h =>
      exact .inl ⟨i, ⟨y, hy.2, hyW⟩, rfl⟩
    | @next _ _ _ i _ h hL =>
      have hi : i ∈ I := ⟨y, ((T.leaf_spec hL (hu.inter (T.op _ _ _))).1 hy).2, hyW⟩
      exact .inr (mem_iUnion₂.mpr ⟨i, hi, ⟨h, hL⟩, y, hy, mem_iInter₂.mp hyN i hi⟩)

private theorem branch (T : Splitting X) {z : X} {t₀ : ℕ → X}
    (hb : ¬T.Good z 0 t₀ univ) :
    ∃ (s : ℕ → X) (U : ℕ → Set X), ∀ n, let V := U (n + 1)
      ¬T.stop V ∧ z ∈ closure V ∧ V ⊆ U n ∧
        (∃ i, V ⊆ T.cells n (fun k ↦ if k < n then s k else t₀ k) i) ∧
        s n = T.pick (if n = 0 then t₀ 0 else s (n - 1)) V := by
  classical
  let A (n : ℕ) := {p : (ℕ → X) × Set X // IsOpen p.2 ∧ ¬T.Good z n p.1 p.2}
  let i (n : ℕ) (a : A n) := (T.descend a.property.1 a.property.2).choose
  let B (n : ℕ) (a : A n) := a.val.2 ∩ T.cells n a.val.1 (i n a)
  let step (n : ℕ) (a : A n) : A (n + 1) :=
    ⟨(T.advance n a.val.1 (B n a), B n a), a.property.1.inter (T.op _ _ _),
      (T.descend a.property.1 a.property.2).choose_spec.2.2⟩
  let a : ∀ n, A n := Nat.rec ⟨(t₀, univ), isOpen_univ, hb⟩ step
  let t (n : ℕ) := (a n).val.1
  let U (n : ℕ) := (a n).val.2
  let s (n : ℕ) := T.pick (t n (n - 1)) (U (n + 1))
  have eq (n : ℕ) : t n = fun k ↦ if k < n then s k else t₀ k := by
    induction n with
    | zero => simp [t, a]
    | succ n ih =>
      change Function.update (t n) n (s n) = _
      ext k
      by_cases h : k = n
      · subst k
        simp
      · rw [Function.update_of_ne h, ih]
        simp only [show k < n + 1 ↔ k < n by omega]
  refine ⟨s, U, fun n ↦ ?_⟩
  have h := (T.descend (a n).property.1 (a n).property.2).choose_spec
  refine ⟨h.1, h.2.1, inter_subset_left, ⟨i n (a n), ?_⟩, ?_⟩
  · rw [← eq n]
    exact inter_subset_right
  · change T.pick (t n (n - 1)) _ = _
    rw [eq n]
    cases n <;> simp

end Splitting

private def Sparse {ι : Type*} (H : ι → Set X) (V : Set X) : Prop :=
  ∀ i j, (closure V ∩ H i).Nonempty → (closure V ∩ H j).Nonempty → i = j

private theorem pick_exists {ι : Type*} (H : ι → Set X) (hd : IsDiscreteFamily H) :
    ∃ pick : X → Set X → X, ∀ a V, ¬Sparse H V →
      pick a V ∈ closure V ∧ (∃ i, pick a V ∈ H i) ∧ ∀ i, a ∈ H i → pick a V ∉ H i := by
  classical
  have aux (a : X) (V : Set X) : ∃ x, ¬Sparse H V →
      x ∈ closure V ∧ (∃ i, x ∈ H i) ∧ ∀ i, a ∈ H i → x ∉ H i := by
    by_cases h : Sparse H V
    · exact ⟨a, fun hn ↦ (hn h).elim⟩
    unfold Sparse at h
    push Not at h
    obtain ⟨i, j, ⟨x, hx, hxi⟩, ⟨y, hy, hyj⟩, hij⟩ := h
    have avoid (b : X) (k : ι) (hb : b ∈ H k) (ha : a ∉ H k) : ∀ l, a ∈ H l → b ∉ H l := by
      intro l hl
      exact disjoint_left.mp (hd.pairwiseDisjoint (show k ≠ l from fun e ↦ ha (e ▸ hl))) hb
    by_cases ha : a ∈ H i
    · exact ⟨y, fun _ ↦ ⟨hy, ⟨j, hyj⟩, avoid y j hyj (disjoint_left.mp
        (hd.pairwiseDisjoint hij) ha)⟩⟩
    exact ⟨x, fun _ ↦ ⟨hx, ⟨i, hxi⟩, avoid x i hxi ha⟩⟩
  choose f hf using aux
  exact ⟨f, hf⟩

private theorem separated_cover [h : ProximalSpace X] {ι : Type*} (H : ι → Set X)
    (hd : IsDiscreteFamily H) (x₀ : X) :
    ∃ F : Set (Set X), ⋃₀ F = univ ∧ LocallyFinite (fun L : F ↦ L.val) ∧
      ∀ L ∈ F, Sparse H L := by
  classical
  obtain ⟨u, he, D, hu, win⟩ := h.out
  subst_vars
  choose V ho hv hf hs using fun n (t : ℕ → X) ↦ small_cover (hu n (past t n))
  obtain ⟨pick, hp⟩ := pick_exists H hd
  let T : Splitting X := ⟨V, Sparse H, pick, ho, hv, hf⟩
  let t₀ : ℕ → X := fun _ ↦ x₀
  have good (z : X) : T.Good z 0 t₀ univ := by
    by_contra hb
    obtain ⟨s, U, hall⟩ := T.branch hb
    have plays (n : ℕ) : s n ∈ closure (U (n + 1)) ∧ (∃ i, s n ∈ H i) ∧
        ∀ i, (if n = 0 then x₀ else s (n - 1)) ∈ H i → s n ∉ H i := by
      obtain ⟨hn, _, _, _, heq⟩ := hall n
      rw [heq]
      exact hp _ _ hn
    have legal (n : ℕ) (y : X) (hy : y ∈ closure (U (n + 1))) :
        (s n, y) ∈ D n (past s n) := by
      obtain ⟨i, hi⟩ := (hall n).2.2.2.1
      let t := fun k ↦ if k < n then s k else t₀ k
      have ht : past t n = past s n := funext fun k ↦ ite_eq_left k.isLt
      rw [← ht]
      exact hs n t i _ (closure_mono hi (plays n).1) _ (closure_mono hi hy)
    obtain ⟨x, hx⟩ := win s (fun n ↦ legal n _ (closure_mono (hall (n + 1)).2.2.1
      (plays (n + 1)).1)) z (fun n ↦ legal n _ (hall n).2.1)
    obtain ⟨W, hw, hW, hun⟩ := hd x
    obtain ⟨n, hn⟩ := eventually_atTop.mp (hx.eventually (hw.eventually_mem hW))
    obtain ⟨i, hi⟩ := (plays n).2.1
    obtain ⟨j, hj⟩ := (plays (n + 1)).2.1
    have heq := hun i j ⟨s n, hn n le_rfl, hi⟩ ⟨s (n + 1), hn _ n.le_succ, hj⟩
    exact (plays (n + 1)).2.2 j (by simpa [← heq] using hi) hj
  let F := {L | T.Leaf 0 t₀ univ L}
  refine ⟨F, eq_univ_of_forall fun z ↦ mem_sUnion.mpr ((good z).1 trivial),
    fun z ↦ ?_, fun L hL ↦ (T.leaf_spec hL isOpen_univ).2.2⟩
  obtain ⟨W, hw, hfin⟩ := (good z).2
  refine ⟨W, hw, (hfin.preimage (f := fun L : F ↦ L.val) Subtype.val_injective.injOn).subset ?_⟩
  exact fun L hL ↦ ⟨L.property, hL⟩

/-- In a proximal space discrete closed families have pairwise disjoint open expansions. -/
theorem collectionwiseNormal [ProximalSpace X] : CollectionwiseNormalSpace X := by
  classical
  constructor
  intro S _ hd
  cases isEmpty_or_nonempty X with
  | inl he => exact ⟨fun _ ↦ ∅, fun _ ↦ isOpen_empty, fun _ x ↦ isEmptyElim x,
      fun _ _ _ ↦ by simp⟩
  | inr he =>
    obtain ⟨F, hF, hf, hs⟩ := separated_cover (fun i : S ↦ i.val) hd he.some
    let J (i : S) := {L : F | ¬(closure L.val ∩ i.val).Nonempty}
    let U (i : S) := (⋃ L : J i, closure L.val.val)ᶜ
    refine ⟨U, fun i ↦ ?_, fun i x hx ↦ ?_, fun i j hij ↦ disjoint_left.mpr fun x hi hj ↦ ?_⟩
    · have h := hf.closure.comp_injective (g := fun L : J i ↦ L.val) Subtype.val_injective
      exact (h.isClosed_iUnion (fun _ ↦ isClosed_closure)).isOpen_compl
    · intro hm
      obtain ⟨L, hl⟩ := mem_iUnion.mp hm
      exact L.property ⟨x, hl, hx⟩
    · obtain ⟨L, hl, hx⟩ := mem_sUnion.mp (hF.symm ▸ mem_univ x : x ∈ ⋃₀ F)
      have hit (k : S) (hk : x ∈ U k) : (closure L ∩ k.val).Nonempty :=
        by_contra fun hn ↦ hk (mem_iUnion.mpr ⟨⟨⟨L, hl⟩, hn⟩, subset_closure hx⟩)
      exact hij (hs _ hl i j (hit i hi) (hit j hj))

/-- Apply collectionwise normality to the product with the unit interval. -/
theorem countablyParacompact_covers [h : ProximalSpace X] : CountablyParacompactSpace X := by
  have := h.prod (of_pseudometrizable (X := unitInterval))
  have := collectionwiseNormal (X := X × unitInterval)
  exact countablyParacompactSpace_of_normalSpace_prod_unitInterval

end TopologyByExample.ProximalSpace
