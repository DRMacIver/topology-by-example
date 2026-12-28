/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Diamond
public import TopologyByExample.Crosswalk.AssertDecl
public import Mathlib.Topology.Separation.GDelta
public import Mathlib.Topology.Bases
import Mathlib.Topology.Compactness.Compact

/-!
# A compact space from countably many nodes at each level

For each `d < ω₁` let `t d n`, `n < ω`, be functions from `ω₁` to `Bool`, of which only the values
at the points `x ≤ d` are used. We call them the nodes at `d`. A node at `d` is active if its value
at `d` is `true`. The space of `t` consists of the functions `f` such that for each `c` with
`f c = true` the function `f` agrees on each finite set of points below `c` with an active node
at `c`. This is a closed subset of the product of `ω₁` copies of `Bool`.

The structure `CompactLSpaceData` gives four conditions on the nodes. Let `F` be a closed subset of
the space. The third condition shows that for almost all `d`, each point `f` of the space with
`f d = true` whose part below `d` belongs to `F` is approximated by active nodes at `d` whose
initial parts belong to `F`. By the fourth condition the value at `d` is then free for almost
all `d`, so that `F` is determined by countably many coordinates. So the space is perfectly normal.
Each of its points has countable support, and hence the space is not separable.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CompactLSpaces

open OrdinalCombinatorics

/-- Countably many nodes at each countable ordinal which give a compact L-space. -/
structure CompactLSpaceData (t : OmegaOne → ℕ → OmegaOne → Bool) : Prop where
  /-- Initial parts of nodes are nodes. -/
  coherent : ∀ e d, e < d → ∀ n, ∃ k, ∀ x ≤ e, t d n x = t e k x
  /-- There is an active node at each ordinal. -/
  active : ∀ d, ∃ n, t d n d = true
  /-- Let a finite set `u k` be given for each node `t e k`. For almost all `d`, finitely many
  active nodes at `d` approximate all active nodes at `d` on a given finite set and on the set which
  belongs to their own initial part. -/
  reading : ∀ (e : OmegaOne) (u : ℕ → Finset OmegaOne), ∃ b, ∀ d, b < d → e < d →
    ∀ a : Finset OmegaOne, ∃ N : ℕ, ∀ n, t d n d = true → ∃ j < N, ∃ k < N, t d j d = true ∧
      (∀ x ≤ e, t d j x = t e k x) ∧ (∀ x ∈ a, x < d → t d n x = t d j x) ∧
        ∀ x ∈ u k, x ≤ e → t d n x = t d j x
  /-- Consider an uncountable family of active nodes with finite sets of points. One of the nodes
  agrees with a later one on its finite set, and the later node has a given value at the ordinal of
  the earlier one. -/
  linked : ∀ E : Set (OmegaOne × ℕ × Finset OmegaOne), (∀ o ∈ E, t o.1 o.2.1 o.1 = true) →
    (∀ b, ∃ o ∈ E, b < o.1) → ∀ i : Bool, ∃ o ∈ E, ∃ p ∈ E, o.1 < p.1 ∧ t p.1 p.2.1 o.1 = i ∧
      ∀ x ∈ o.2.2, x < o.1 → t p.1 p.2.1 x = t o.1 o.2.1 x

/-- There are nodes which give a compact L-space. -/
@[expose] def CompactLSpacePrinciple : Prop := ∃ t, CompactLSpaceData t

/-- The space of the nodes `t`. -/
@[expose] def nodeSpace (t : OmegaOne → ℕ → OmegaOne → Bool) : Set (OmegaOne → Bool) :=
  {f | ∀ c, f c = true → ∀ a : Finset OmegaOne, ∃ m, t c m c = true ∧
    ∀ x ∈ a, x < c → t c m x = f x}

variable {t : OmegaOne → ℕ → OmegaOne → Bool} {F : Set (OmegaOne → Bool)}

/-! ### Topology -/

/-- A set which depends on finitely many coordinates is open. -/
private theorem isOpen_of_finset {A : Set (OmegaOne → Bool)} (a : Finset OmegaOne)
    (h : ∀ f ∈ A, ∀ g, (∀ x ∈ a, f x = g x) → g ∈ A) : IsOpen A := by
  refine isOpen_pi_iff.mpr fun f hf ↦ ⟨a, fun x ↦ {f x}, fun x _ ↦ ⟨isOpen_discrete _, rfl⟩,
    fun g hg ↦ h f hf g fun x hx ↦ (mem_singleton_iff.mp (hg x hx)).symm⟩

private theorem isClosed_nodeSpace : IsClosed (nodeSpace t) := by
  have h : nodeSpace t = ⋂ (c) (a : Finset OmegaOne),
      {f | f c = true → ∃ m, t c m c = true ∧ ∀ x ∈ a, x < c → t c m x = f x} := by
    ext f
    simp only [nodeSpace, mem_ofPred_eq, mem_iInter]
    exact ⟨fun h c a hc ↦ h c hc a, fun h c hc a ↦ h c a hc⟩
  rw [h]
  refine isClosed_iInter fun c ↦ isClosed_iInter fun a ↦ isOpen_compl_iff.mp ?_
  classical
  refine isOpen_of_finset (insert c a) fun f hf g hfg hg ↦ hf fun hc ↦ ?_
  obtain ⟨m, hm, h⟩ := hg (hfg c (Finset.mem_insert_self _ _) ▸ hc)
  exact ⟨m, hm, fun x hx hxc ↦ (h x hx hxc).trans (hfg x (Finset.mem_insert_of_mem hx)).symm⟩

/-- On each finite subset of `S` the function `f` agrees with a member of `F`. -/
private def Near (F : Set (OmegaOne → Bool)) (S : Set OmegaOne) (f : OmegaOne → Bool) : Prop :=
  ∀ a : Finset OmegaOne, (∀ x ∈ a, x ∈ S) → ∃ g ∈ F, ∀ x ∈ a, g x = f x

private theorem Near.of_mem {S : Set OmegaOne} {f : OmegaOne → Bool} (hf : f ∈ F) : Near F S f :=
  fun _ _ ↦ ⟨f, hf, fun _ _ ↦ rfl⟩

private theorem Near.mem {f : OmegaOne → Bool} (hF : IsClosed F) (h : Near F univ f) : f ∈ F := by
  by_contra hf
  obtain ⟨a, u, hu, ha⟩ := isOpen_pi_iff.mp hF.isOpen_compl f hf
  obtain ⟨g, hg, hga⟩ := h a fun _ _ ↦ mem_univ _
  exact ha (fun x hx ↦ (hga x hx).symm ▸ (hu x hx).2) hg

/-- A set is approximated if all its initial segments are. -/
private theorem Near.of_forall {S : Set OmegaOne} {f : OmegaOne → Bool} (hF : F.Nonempty)
    (h : ∀ d ∈ S, Near F (Iic d) f) : Near F S f := by
  intro a ha
  rcases a.eq_empty_or_nonempty with rfl | hne
  · exact hF.imp fun g hg ↦ ⟨hg, fun x hx ↦ (Finset.notMem_empty x hx).elim⟩
  · exact h _ (ha _ (a.max'_mem hne)) a fun x hx ↦ a.le_max' x hx

/-! ### Closed sets are determined by countably many coordinates -/

/-- A recursion of length `ω₁`. -/
private theorem exists_seq {P : OmegaOne → OmegaOne → Prop} (hP : ∀ e, ∃ d, e < d ∧ P e d) :
    ∃ s e : OmegaOne → OmegaOne, ∀ ξ, (∀ η < ξ, s η < e ξ) ∧ e ξ < s ξ ∧ P (e ξ) (s ξ) := by
  choose g hg using hP
  have hb (ξ : OmegaOne) (r : ∀ η, η < ξ → OmegaOne) : ∃ b, ∀ η (h : η < ξ), r η h < b := by
    obtain ⟨b, hb⟩ := exists_bound_of_countable (A := range fun η : Iio ξ ↦ r η.val η.property)
      (countable_range _)
    exact ⟨b, fun η h ↦ hb ⟨⟨η, h⟩, rfl⟩⟩
  choose B hB using hb
  let s : OmegaOne → OmegaOne := WellFounded.fix (r := (· < ·)) wellFounded_lt
    fun ξ r ↦ g (B ξ r)
  have hs (ξ) : s ξ = g (B ξ fun η _ ↦ s η) := WellFounded.fix_eq _ _ ξ
  refine ⟨s, fun ξ ↦ B ξ fun η _ ↦ s η, fun ξ ↦ ⟨fun η h ↦ hB ξ (fun η _ ↦ s η) η h, ?_⟩⟩
  rw [hs ξ]
  exact hg _

/-- An active node at `d` whose part up to `e` is approximated by `F`, but not together with the
value `i` at `d` and its values on `a`. -/
private def Bad (t : OmegaOne → ℕ → OmegaOne → Bool) (F : Set (OmegaOne → Bool)) (i : Bool)
    (e d : OmegaOne) (n : ℕ) (a : Finset OmegaOne) : Prop :=
  t d n d = true ∧ Near F (Iic e) (t d n) ∧
    ∀ g ∈ F, (∀ x ∈ a, x < d → g x = t d n x) → g d ≠ i

private theorem exists_bad (ht : CompactLSpaceData t) (e : OmegaOne) : ∃ b, ∀ d, b < d → e < d →
    ∀ f ∈ nodeSpace t, f d = true → Near F (Iio d) f → ∀ (i : Bool) (a : Finset OmegaOne),
      (∀ g ∈ F, (∀ x ∈ a, x < d → g x = f x) → g d ≠ i) → ∃ n, Bad t F i e d n a := by
  classical
  have h (k : ℕ) : ∃ c : Finset OmegaOne, (∀ x ∈ c, x ≤ e) ∧
      ((∃ g ∈ F, ∀ x ∈ c, g x = t e k x) → Near F (Iic e) (t e k)) := by
    by_cases hk : Near F (Iic e) (t e k)
    · exact ⟨∅, fun x hx ↦ (Finset.notMem_empty x hx).elim, fun _ ↦ hk⟩
    · obtain ⟨c, hc⟩ := not_forall.mp hk
      obtain ⟨hc, hn⟩ := Classical.not_imp.mp hc
      exact ⟨c, hc, fun h ↦ (hn h).elim⟩
  choose u hu hun using h
  obtain ⟨b, hb⟩ := ht.reading e u
  refine ⟨b, fun d hbd hed f hf hfd hn i a ha ↦ ?_⟩
  obtain ⟨N, hN⟩ := hb d hbd hed a
  obtain ⟨m, hm, hmf⟩ := hf d hfd (a ∪ (Finset.range N).biUnion u)
  obtain ⟨j, -, k, hk, hj, hjk, hja, hju⟩ := hN m hm
  have hfa (x) (hx : x ∈ a) (hxd : x < d) : f x = t d j x :=
    (hmf x (Finset.mem_union_left _ hx) hxd).symm.trans (hja x hx hxd)
  have hfu (x) (hx : x ∈ u k) : f x = t e k x := by
    rw [← hjk x (hu k x hx), ← hju x hx (hu k x hx)]
    exact (hmf x (Finset.mem_union_right _ (Finset.mem_biUnion.mpr
      ⟨k, Finset.mem_range.mpr hk, hx⟩)) ((hu k x hx).trans_lt hed)).symm
  refine ⟨j, hj, fun c hc ↦ ?_, fun g hg hga ↦ ha g hg fun x hx hxd ↦
    (hga x hx hxd).trans (hfa x hx hxd).symm⟩
  obtain ⟨g, hg, hgu⟩ := hn (u k) fun x hx ↦ (hu k x hx).trans_lt hed
  obtain ⟨g, hg, hgc⟩ := hun k ⟨g, hg, fun x hx ↦ (hgu x hx).trans (hfu x hx)⟩ c hc
  exact ⟨g, hg, fun x hx ↦ (hgc x hx).trans (hjk x (hc x hx)).symm⟩

/-- For almost all `d` the value at `d` is free. -/
private theorem exists_free (ht : CompactLSpaceData t) (F : Set (OmegaOne → Bool)) :
    ∃ b, ∀ d, b < d → ∀ f ∈ nodeSpace t, f d = true → Near F (Iio d) f →
      ∀ (i : Bool) (a : Finset OmegaOne), ∃ g ∈ F, (∀ x ∈ a, x < d → g x = f x) ∧ g d = i := by
  by_contra! hcon
  have hP (e : OmegaOne) : ∃ d, e < d ∧ ∃ i n a, Bad t F i e d n a := by
    obtain ⟨b, hb⟩ := exists_bad (F := F) ht e
    obtain ⟨d, hd, f, hf, hfd, hn, i, a, h⟩ := hcon (max e b)
    exact ⟨d, (le_max_left _ _).trans_lt hd, i, _, a, (hb d ((le_max_right _ _).trans_lt hd)
      ((le_max_left _ _).trans_lt hd) f hf hfd hn i a h).choose_spec⟩
  obtain ⟨s, e, hs⟩ := exists_seq hP
  choose hlt hes i n a hbad using hs
  have hmono : StrictMono s := fun η ξ h ↦ (hlt ξ η h).trans (hes ξ)
  have key (j : Bool) : ¬∀ b, ∃ ξ, b < ξ ∧ i ξ = j := by
    intro hj
    obtain ⟨o, ⟨η, hη, rfl⟩, p, ⟨ξ, hξ, rfl⟩, hηξ, hv, hx⟩ := ht.linked
      {o | ∃ ξ, i ξ = j ∧ (s ξ, n ξ, a ξ) = o} (by
        rintro _ ⟨ξ, -, rfl⟩
        exact (hbad ξ).1) (fun b ↦ by
        obtain ⟨ξ, hξ, h⟩ := hj b
        exact ⟨_, ⟨ξ, h, rfl⟩, hξ.trans_le hmono.le_apply⟩) j
    classical
    have hle : s η < e ξ := hlt ξ η (hmono.lt_iff_lt.mp hηξ)
    obtain ⟨g, hg, hgx⟩ := (hbad ξ).2.1 (insert (s η) ((a η).filter (· < s η))) (by
      intro x hx
      rcases Finset.mem_insert.mp hx with rfl | hx
      exacts [hle.le, ((Finset.mem_filter.mp hx).2.trans hle).le])
    refine (hbad η).2.2 g hg (fun x hxa hxs ↦ ?_)
      (((hgx _ (Finset.mem_insert_self _ _)).trans hv).trans hη.symm)
    exact (hgx x (Finset.mem_insert_of_mem (Finset.mem_filter.mpr ⟨hxa, hxs⟩))).trans (hx x hxa hxs)
  have h1 := key true
  have h2 := key false
  push Not at h1 h2
  obtain ⟨b, hb⟩ := h1
  obtain ⟨c, hc⟩ := h2
  obtain ⟨d, hd⟩ := exists_bound_of_countable (A := {max b c}) (countable_singleton _)
  have hd : max b c < d := hd rfl
  cases h : i d with
  | false => exact hc d ((le_max_right _ _).trans_lt hd) h
  | true => exact hb d ((le_max_left _ _).trans_lt hd) h

/-- A closed subset of the space is determined by countably many coordinates. -/
private theorem exists_level (ht : CompactLSpaceData t) (hF : IsClosed F) :
    ∃ e, ∀ f ∈ nodeSpace t, Near F (Iic e) f → F ⊆ nodeSpace t → f ∈ F := by
  obtain ⟨b, hb⟩ := exists_free ht F
  refine ⟨b, fun f hf hn hFt ↦ ?_⟩
  have hne : F.Nonempty :=
    let ⟨g, hg, _⟩ := hn ∅ fun x hx ↦ (Finset.notMem_empty x hx).elim
    ⟨g, hg⟩
  refine Near.mem hF (Near.of_forall hne fun d hd ↦ ?_)
  clear hd
  induction d using WellFoundedLT.induction with
  | ind d ih =>
    rcases le_or_gt d b with hd | hd
    · exact fun a ha ↦ hn a fun x hx ↦ (ha x hx).trans hd
    have hd' : Near F (Iio d) f := Near.of_forall hne fun c hc ↦ ih c hc
    have hfin {a : Finset OmegaOne} {g : OmegaOne → Bool} (ha : ∀ x ∈ a, x ≤ d)
        (h : ∀ x ∈ a, x < d → g x = f x) (hg : g d = f d) : ∀ x ∈ a, g x = f x := fun x hx ↦ by
      rcases (ha x hx).lt_or_eq with hxd | rfl
      exacts [h x hx hxd, hg]
    intro a ha
    cases hfd : f d with
    | true =>
      obtain ⟨g, hg, hga, hgd⟩ := hb d hd f hf hfd hd' true a
      exact ⟨g, hg, hfin ha hga (hgd.trans hfd.symm)⟩
    | false =>
      classical
      obtain ⟨g, hg, hga⟩ := hd' (a.filter (· < d)) fun x hx ↦ (Finset.mem_filter.mp hx).2
      have hga (x) (hx : x ∈ a) (hxd : x < d) : g x = f x :=
        hga x (Finset.mem_filter.mpr ⟨hx, hxd⟩)
      cases hgd : g d with
      | false => exact ⟨g, hg, hfin ha hga (hgd.trans hfd.symm)⟩
      | true =>
        obtain ⟨h, hh, hha, hhd⟩ := hb d hd g (hFt hg) hgd (.of_mem hg) false a
        exact ⟨h, hh, hfin ha (fun x hx hxd ↦ (hha x hx hxd).trans (hga x hx hxd))
          (hhd.trans hfd.symm)⟩

/-! ### Properties of the space -/

private theorem countable_Iic (e : OmegaOne) : Countable (Iic e) := by
  obtain ⟨b, hb⟩ := exists_bound_of_countable (countable_singleton e)
  have h : Iic e ⊆ Iio b := fun x (hx : x ≤ e) ↦ hx.trans_lt (hb rfl)
  exact ((to_countable (Iio b)).mono h).to_subtype

instance : CompactSpace (nodeSpace t) := isCompact_iff_compactSpace.mp isClosed_nodeSpace.isCompact

/-- The space of the nodes is perfectly normal. -/
theorem CompactLSpaceData.perfectlyNormalSpace (ht : CompactLSpaceData t) :
    PerfectlyNormalSpace (nodeSpace t) where
  closed_gdelta C hC := by
    let F : Set (OmegaOne → Bool) := Subtype.val '' C
    have hF : IsClosed F := isClosed_nodeSpace.isClosedEmbedding_subtypeVal.isClosedMap C hC
    obtain ⟨e, he⟩ := exists_level ht hF
    have := countable_Iic e
    have h : C = ⋂ a : Finset (Iic e), {f : nodeSpace t | ∃ g ∈ F, ∀ x ∈ a, g x = f.val x} := by
      ext f
      simp only [mem_iInter, mem_ofPred_eq]
      refine ⟨fun hf a ↦ ⟨f, ⟨f, hf, rfl⟩, fun _ _ ↦ rfl⟩, fun hf ↦ ?_⟩
      obtain ⟨g, hg, hgf⟩ := he f f.property (fun a ha ↦ by
        obtain ⟨g, hg, h⟩ := hf (a.subtype (· ∈ Iic e))
        exact ⟨g, hg, fun x hx ↦ h ⟨x, ha x hx⟩ (Finset.mem_subtype.mpr hx)⟩)
        (Subtype.coe_image_subset _ _)
      exact Subtype.val_injective hgf ▸ hg
    rw [h]
    refine .iInter fun a ↦ IsOpen.isGδ ?_
    classical
    refine (isOpen_of_finset (A := {f | ∃ g ∈ F, ∀ x ∈ a, g x = f x}) (a.image Subtype.val)
      fun f ⟨g, hg, h⟩ f' hf ↦ ⟨g, hg, fun x hx ↦ (h x hx).trans
        (hf x (Finset.mem_image_of_mem _ hx))⟩).preimage continuous_subtypeVal

/-- Cutting off a point of the space gives a point of the space. -/
private theorem cut_mem {f : OmegaOne → Bool} (hf : f ∈ nodeSpace t) (c : OmegaOne) :
    (fun x ↦ if x < c then f x else false) ∈ nodeSpace t := by
  intro d hd a
  beta_reduce at hd ⊢
  have hdc : d < c := by
    by_contra h
    simp only [ite_eq_right h, Bool.false_eq_true] at hd
  obtain ⟨m, hm, h⟩ := hf d (by rwa [ite_eq_left hdc] at hd) a
  exact ⟨m, hm, fun x hx hxd ↦ by rw [h x hx hxd, ite_eq_left (hxd.trans hdc)]⟩

/-- The points of the space have countable support. -/
private theorem exists_support (ht : CompactLSpaceData t) {f : OmegaOne → Bool}
    (hf : f ∈ nodeSpace t) : ∃ e, ∀ c, e < c → f c = false := by
  obtain ⟨e, he⟩ := exists_level ht (isClosed_singleton (x := f))
  refine ⟨e, fun c hc ↦ ?_⟩
  have h : (fun x ↦ if x < c then f x else false) = f :=
    he _ (cut_mem hf c) (fun a ha ↦ ⟨f, rfl, fun x hx ↦ (ite_eq_left ((ha x hx).trans_lt hc)).symm⟩)
      (singleton_subset_iff.mpr hf)
  exact (congrFun h c).symm.trans (ite_eq_right (lt_irrefl c))

/-- The space has a point with value `true` at a given ordinal. -/
private theorem exists_point (ht : CompactLSpaceData t) (c : OmegaOne) :
    ∃ f ∈ nodeSpace t, f c = true := by
  obtain ⟨n, hn⟩ := ht.active c
  refine ⟨fun x ↦ if x ≤ c then t c n x else false, fun d hd a ↦ ?_, (ite_eq_left le_rfl).trans hn⟩
  beta_reduce at hd ⊢
  have hdc : d ≤ c := by
    by_contra h
    simp only [ite_eq_right h, Bool.false_eq_true] at hd
  rw [ite_eq_left hdc] at hd
  obtain ⟨m, hm⟩ : ∃ m, ∀ x ≤ d, t c n x = t d m x := by
    rcases hdc.lt_or_eq with h | rfl
    exacts [ht.coherent d c h n, ⟨n, fun _ _ ↦ rfl⟩]
  exact ⟨m, (hm d le_rfl).symm.trans hd, fun x _ hx ↦ by
    rw [ite_eq_left (hx.le.trans hdc), hm x hx.le]⟩

/-- The space of the nodes is not separable. -/
theorem CompactLSpaceData.not_separableSpace (ht : CompactLSpaceData t) :
    ¬SeparableSpace (nodeSpace t) := by
  rintro ⟨D, hD, hd⟩
  choose e he using fun f : nodeSpace t ↦ exists_support ht f.property
  obtain ⟨b, hb⟩ := exists_bound_of_countable (hD.image e)
  obtain ⟨f, hf, hfb⟩ := exists_point ht b
  have ho : IsOpen {f : nodeSpace t | f.val b = true} :=
    (isOpen_of_finset (A := {f | f b = true}) {b} fun _ hf _ hg ↦
      (hg b (Finset.mem_singleton_self b)).symm.trans hf).preimage continuous_subtypeVal
  obtain ⟨g, hg, hgD⟩ := hd.inter_open_nonempty _ ho ⟨⟨f, hf⟩, hfb⟩
  exact Bool.false_ne_true ((he g b (hb (mem_image_of_mem e hgD))).symm.trans hg)

/-- **A compact L-space.** The principle gives a compact Hausdorff space which is perfectly normal
and not separable. -/
theorem CompactLSpacePrinciple.exists_space (h : CompactLSpacePrinciple) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧ PerfectlyNormalSpace X ∧
      ¬SeparableSpace X :=
  let ⟨t, ht⟩ := h
  ⟨nodeSpace t, inferInstance, inferInstance, inferInstance, ht.perfectlyNormalSpace,
    ht.not_separableSpace⟩

/-- The principle refutes the statement that every perfectly normal compact Hausdorff space is
separable. -/
theorem CompactLSpacePrinciple.not_forall_separableSpace (h : CompactLSpacePrinciple) :
    ¬∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X → PerfectlyNormalSpace X →
      SeparableSpace X := fun hL ↦
  let ⟨X, _, h1, h2, h3, h⟩ := h.exists_space
  h (hL X h1 h2 h3)

end TopologyByExample.CompactLSpaces

assert_standard_axioms TopologyByExample.CompactLSpaces.CompactLSpacePrinciple.exists_space
