/-
Copyright (c) 2026 Lucas Wiman, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import TopologyByExample.Theorems.BardylaOsipov.Basic
import Mathlib.Order.Zorn

/-!
# The Wallman `κ`-bounded extension

For a topological space `H`, `Wallman H κ` is the space of families `p` of subsets of `H` such that

* (W1) every member of `p` is closed;
* (W2) `∅ ∉ p`;
* (W3) `p` is closed under binary intersections;
* (W4) a closed set meeting every member of `p` belongs to `p`;
* (W5) `p` contains the closure of some set of cardinality at most κ,

topologised by the sets `⟨U⟩ = {p | ∃ F ∈ p, F ⊆ U}` with `U` open, which form a basis.

Main results:

* `Wallman.instT1Space`: `Wallman H κ` is `T₁` (for every `H`);
* `Wallman.regularSpace_of_total`: `Wallman H κ` is regular when `H` is totally κ-normal;
* `Wallman.kappaBounded`: the extension is κ-bounded for infinite κ (more precisely,
  `Wallman.isCompact_setOf_closure_mem`: for `C ⊆ H` of size at most κ the points
  containing `closure C`
  form a compact set);
* `Wallman.embed`: for `T₁` spaces `H`, the map `x ↦ {F closed | x ∈ F}` is a continuous
  injection `H → Wallman H κ` with dense range.

This is the construction in §1 of S. Bardyla and A. Osipov, *On regular
κ-bounded spaces admitting only constant continuous mappings into T₁ spaces of pseudo-character
≤ κ* (arXiv:1912.10423, preprint), where the corresponding facts are their Propositions 1 and 3
(the direction used here). The space and the statements follow the paper; the proofs written
here are the agents' own reconstruction (the cover argument for compactness goes through
Alexander's subbasis theorem and Zorn's lemma). Not claimed as new.

The countable version of this file was written by Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman). The generalization was written
by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open scoped Cardinal
open Set Filter Topology TopologicalSpace

universe u

namespace TopologyByExample.BardylaOsipov

variable (H : Type u) [TopologicalSpace H]

/-- A point of the Wallman `κ`-bounded extension: a family of closed sets (W1) not containing the
empty set (W2), closed under binary intersections (W3), maximal in the sense that a closed set
meeting every member is a member (W4), and containing the closure of a set
of size at most κ (W5). -/
structure IsWallmanPoint (p : Set (Set H)) (κ : Cardinal.{u} := ℵ₀) : Prop where
  /-- (W1) every member is closed. -/
  isClosed_of_mem : ∀ F ∈ p, IsClosed F
  /-- (W2) the empty set is not a member. -/
  empty_notMem : ∅ ∉ p
  /-- (W3) closure under binary intersections. -/
  inter_mem : ∀ F ∈ p, ∀ G ∈ p, F ∩ G ∈ p
  /-- (W4) a closed set meeting every member is a member. -/
  mem_of_forall_nonempty : ∀ G, IsClosed G → (∀ F ∈ p, (G ∩ F).Nonempty) → G ∈ p
  /-- (W5) some member is the closure of a set of size at most κ. -/
  exists_small : ∃ C : Set H, #C ≤ κ ∧ closure C ∈ p

/-- The underlying set of the Wallman `κ`-bounded extension of `H`. -/
def Wallman (κ : Cardinal.{u} := ℵ₀) : Type u := {p : Set (Set H) // IsWallmanPoint H p κ}

variable {H} {κ : Cardinal.{u}}

namespace IsWallmanPoint

variable {p : Set (Set H)} (hp : IsWallmanPoint H p κ)
include hp

/-- Members of a Wallman point are nonempty. -/
theorem nonempty_of_mem {F : Set H} (hF : F ∈ p) : F.Nonempty :=
  ne_empty_iff_nonempty.1 fun h => hp.empty_notMem (h ▸ hF)

/-- A closed set outside a Wallman point misses some member. -/
theorem exists_disjoint_of_notMem {G : Set H} (hG : IsClosed G) (hGp : G ∉ p) :
    ∃ F ∈ p, G ∩ F = ∅ := by
  by_contra h
  push Not at h
  exact hGp (hp.mem_of_forall_nonempty G hG h)

/-- A Wallman point is upward closed among closed sets. -/
theorem mem_of_subset {F G : Set H} (hF : F ∈ p) (hG : IsClosed G) (hFG : F ⊆ G) : G ∈ p :=
  hp.mem_of_forall_nonempty G hG fun M hM =>
    (hp.nonempty_of_mem (hp.inter_mem F hF M hM)).mono (inter_subset_inter_left M hFG)

/-- The whole space belongs to every Wallman point. -/
theorem univ_mem : univ ∈ p := by
  obtain ⟨C, -, hC⟩ := hp.exists_small
  exact hp.mem_of_subset hC isClosed_univ (subset_univ _)

/-- A Wallman point is closed under finite intersections. -/
theorem biInter_mem {ι : Type*} {s : Set ι} (hs : s.Finite) {f : ι → Set H}
    (hf : ∀ i ∈ s, f i ∈ p) : (⋂ i ∈ s, f i) ∈ p := by
  induction s, hs using Set.Finite.induction_on with
  | empty => simpa only [mem_empty_iff_false, iInter_of_empty, iInter_univ] using hp.univ_mem
  | insert _ _ ih =>
    rw [biInter_insert]
    exact hp.inter_mem _ (hf _ (mem_insert _ _)) _
      (ih fun i hi => hf i (mem_insert_of_mem _ hi))

/-- Wallman points are pairwise incomparable: one contained in another is equal to it. -/
theorem eq_of_subset {q : Set (Set H)} (hq : IsWallmanPoint H q κ) (hpq : p ⊆ q) : p = q := by
  refine hpq.antisymm fun G hGq => ?_
  by_contra hGp
  obtain ⟨F, hFp, hGF⟩ := hp.exists_disjoint_of_notMem (hq.isClosed_of_mem G hGq) hGp
  exact hq.empty_notMem (hGF ▸ hq.inter_mem G hGq F (hpq hFp))

end IsWallmanPoint

namespace Wallman

/-- The basic set `⟨U⟩` of the points having a member inside `U`. -/
def basicOpen (κ : Cardinal.{u}) (U : Set H) : Set (Wallman H κ) := {p | ∃ F ∈ p.val, F ⊆ U}

variable (H κ) in
/-- The basis of the Wallman topology: the sets `⟨U⟩` for `U` open. -/
def basis : Set (Set (Wallman H κ)) := {s | ∃ U, IsOpen U ∧ s = basicOpen κ U}

/-- The Wallman topology, generated by the sets `⟨U⟩`, `U` open. -/
instance : TopologicalSpace (Wallman H κ) := generateFrom (basis H κ)

/-- `⟨·⟩` is monotone. -/
theorem basicOpen_mono {U V : Set H} (h : U ⊆ V) : basicOpen κ U ⊆ basicOpen κ V :=
  fun _ ⟨F, hF, hFU⟩ => ⟨F, hF, hFU.trans h⟩

/-- `⟨U ∩ V⟩ = ⟨U⟩ ∩ ⟨V⟩`. -/
theorem basicOpen_inter (U V : Set H) : basicOpen κ (U ∩ V) = basicOpen κ U ∩ basicOpen κ V := by
  refine Subset.antisymm (fun p ⟨F, hF, hFUV⟩ => ⟨⟨F, hF, hFUV.trans inter_subset_left⟩,
    ⟨F, hF, hFUV.trans inter_subset_right⟩⟩) ?_
  rintro p ⟨⟨F, hF, hFU⟩, ⟨G, hG, hGV⟩⟩
  exact ⟨F ∩ G, p.property.inter_mem F hF G hG, inter_subset_inter hFU hGV⟩

/-- `⟨univ⟩` is the whole space. -/
theorem basicOpen_univ : basicOpen κ (univ : Set H) = univ :=
  eq_univ_of_forall fun p => ⟨univ, p.property.univ_mem, subset_rfl⟩

/-- For `U` open, a point lies outside `⟨U⟩` exactly when it contains `Uᶜ`. -/
theorem notMem_basicOpen_iff {U : Set H} (hU : IsOpen U) {p : Wallman H κ} :
    p ∉ basicOpen κ U ↔ Uᶜ ∈ p.val := by
  constructor
  · intro h
    refine p.property.mem_of_forall_nonempty _ hU.isClosed_compl fun F hF => ?_
    by_contra hne
    exact h ⟨F, hF, fun x hx => by_contra fun hxU => hne ⟨x, hxU, hx⟩⟩
  · rintro h ⟨F, hF, hFU⟩
    refine p.property.empty_notMem ?_
    have := p.property.inter_mem _ h F hF
    have hUF : Uᶜ ∩ F = ∅ := eq_empty_iff_forall_notMem.2 fun x hx => hx.1 (hFU hx.2)
    rwa [hUF] at this

/-- The sets `⟨U⟩`, `U` open, form a basis of the Wallman topology. -/
theorem isTopologicalBasis : IsTopologicalBasis (basis H κ) where
  exists_subset_inter := by
    rintro _ ⟨U, hU, rfl⟩ _ ⟨V, hV, rfl⟩ p hp
    exact ⟨basicOpen κ (U ∩ V), ⟨U ∩ V, hU.inter hV, rfl⟩, by rwa [basicOpen_inter],
      (basicOpen_inter (κ := κ) U V).subset⟩
  sUnion_eq := sUnion_eq_univ_iff.2 fun p =>
    ⟨basicOpen κ (univ : Set H), ⟨univ, isOpen_univ, rfl⟩, by rw [basicOpen_univ]; exact mem_univ p⟩
  eq_generateFrom := rfl

/-- `⟨U⟩` is open for `U` open. -/
theorem isOpen_basicOpen {U : Set H} (hU : IsOpen U) : IsOpen (basicOpen κ U) :=
  (isTopologicalBasis (κ := κ)).isOpen ⟨U, hU, rfl⟩

/-- For `G` closed, the points containing `G` form a closed set (its complement is `⟨Gᶜ⟩`). -/
theorem isClosed_setOf_mem {G : Set H} (hG : IsClosed G) :
    IsClosed {p : Wallman H κ | G ∈ p.val} := by
  have : {p : Wallman H κ | G ∈ p.val}ᶜ = basicOpen κ Gᶜ := by
    ext p
    rw [mem_compl_iff, mem_ofPred_eq, ← compl_compl G,
      ← notMem_basicOpen_iff (κ := κ) hG.isOpen_compl, compl_compl, not_not]
  exact isOpen_compl_iff.1 (this ▸ isOpen_basicOpen (κ := κ) hG.isOpen_compl)

/-- The Wallman extension is `T₁`. -/
instance instT1Space : T1Space (Wallman H κ) := by
  rw [t1Space_iff_exists_open]
  intro p q hpq
  have : ¬ p.val ⊆ q.val := fun h => hpq (Subtype.ext (p.property.eq_of_subset q.property h))
  obtain ⟨F, hFp, hFq⟩ := not_subset.1 this
  obtain ⟨G, hGq, hFG⟩ :=
    q.property.exists_disjoint_of_notMem (p.property.isClosed_of_mem F hFp) hFq
  have hG := q.property.isClosed_of_mem G hGq
  refine ⟨basicOpen κ Gᶜ, isOpen_basicOpen (κ := κ) hG.isOpen_compl,
    ⟨F, hFp, subset_compl_iff_disjoint_right.2 (disjoint_iff_inter_eq_empty.2 hFG)⟩, ?_⟩
  rwa [notMem_basicOpen_iff (κ := κ) hG.isOpen_compl, compl_compl]

/-- The Wallman extension of a totally κ-normal space is regular. -/
theorem regularSpace_of_total (h : TotallyKappaNormal κ H) : RegularSpace (Wallman H κ) := by
  refine .of_exists_mem_nhds_isClosed_subset fun p s hs => ?_
  obtain ⟨_, ⟨U, hU, rfl⟩, ⟨F, hFp, hFU⟩, hUs⟩ := (isTopologicalBasis (κ := κ)).mem_nhds_iff.1 hs
  obtain ⟨C, hC, hCp⟩ := p.property.exists_small
  have hF' : F ∩ closure C ∈ p.val := p.property.inter_mem _ hFp _ hCp
  obtain ⟨V, hV, hFV, hVU⟩ := h C hC (F ∩ closure C)
    ((p.property.isClosed_of_mem F hFp).inter isClosed_closure) inter_subset_right U hU
    (inter_subset_left.trans hFU)
  refine ⟨{q | closure V ∈ q.val}, ?_, isClosed_setOf_mem (κ := κ) isClosed_closure,
    fun q hq => hUs ⟨_, hq, hVU⟩⟩
  refine mem_of_superset ((isOpen_basicOpen (κ := κ) hV).mem_nhds ⟨_, hF', hFV⟩) ?_
  rintro q ⟨G, hGq, hGV⟩
  exact q.property.mem_of_subset hGq isClosed_closure (hGV.trans subset_closure)

/-- For `C ⊆ H` of size at most κ, the points containing `closure C` form
a compact set. -/
theorem isCompact_setOf_closure_mem {C : Set H} (hC : #C ≤ κ) :
    IsCompact {q : Wallman H κ | closure C ∈ q.val} := by
  refine isCompact_generateFrom rfl fun P hPB hcov => ?_
  by_contra hfin
  push Not at hfin
  set 𝒰 : Set (Set H) := {U | IsOpen U ∧ basicOpen κ U ∈ P} with h𝒰
  -- the closed sets `closure C` and `Uᶜ`, `U ∈ 𝒰`, have the finite intersection property
  have key : ∀ s ⊆ 𝒰, s.Finite → (closure C ∩ ⋂ U ∈ s, Uᶜ).Nonempty := by
    intro s hs hsf
    by_contra hne
    rw [not_nonempty_iff_eq_empty] at hne
    refine hfin (basicOpen κ '' s) (image_subset_iff.2 fun U hU => (hs hU).2) (hsf.image _) ?_
    intro q hq
    by_contra hq'
    have hc : ∀ U ∈ s, Uᶜ ∈ q.val := fun U hU =>
      (notMem_basicOpen_iff (hs hU).1).1 fun h => hq' ⟨_, mem_image_of_mem _ hU, h⟩
    have := q.property.inter_mem _ hq _ (q.property.biInter_mem hsf hc)
    rw [hne] at this
    exact q.property.empty_notMem this
  -- Zorn: extend to a maximal family of nonempty closed sets closed under intersections
  set S : Set (Set (Set H)) :=
    {m | (∀ M ∈ m, IsClosed M ∧ M.Nonempty) ∧ ∀ M ∈ m, ∀ N ∈ m, M ∩ N ∈ m} with hS
  set x0 : Set (Set H) := {A | ∃ s ⊆ 𝒰, s.Finite ∧ A = closure C ∩ ⋂ U ∈ s, Uᶜ} with hx0
  have hx0S : x0 ∈ S := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨s, hs, hsf, rfl⟩
      exact ⟨isClosed_closure.inter (isClosed_biInter fun U hU => (hs hU).1.isClosed_compl),
        key s hs hsf⟩
    · rintro _ ⟨s, hs, hsf, rfl⟩ _ ⟨t, ht, htf, rfl⟩
      refine ⟨s ∪ t, union_subset hs ht, hsf.union htf, ?_⟩
      rw [biInter_union]
      ext x
      simp only [mem_inter_iff]
      tauto
  obtain ⟨m, hxm, hmax⟩ := zorn_subset_nonempty S (fun c hcS hc _ =>
    ⟨⋃₀ c, ⟨fun M ⟨_, hm, hM⟩ => (hcS hm).1 M hM,
      fun M ⟨m₁, hm₁, hM⟩ N ⟨m₂, hm₂, hN⟩ => by
        rcases hc.total hm₁ hm₂ with h | h
        · exact ⟨m₂, hm₂, (hcS hm₂).2 _ (h hM) _ hN⟩
        · exact ⟨m₁, hm₁, (hcS hm₁).2 _ hM _ (h hN)⟩⟩,
      fun _ hs => subset_sUnion_of_mem hs⟩) x0 hx0S
  have hm := hmax.prop
  have hCm : closure C ∈ m := hxm ⟨∅, empty_subset _, finite_empty, by simp⟩
  have hW : IsWallmanPoint H m κ :=
    { isClosed_of_mem := fun M hM => (hm.1 M hM).1
      empty_notMem := fun h => not_nonempty_empty (hm.1 ∅ h).2
      inter_mem := hm.2
      mem_of_forall_nonempty := by
        intro G hG hGm
        have hm' : {N | IsClosed N ∧ ∃ M ∈ m, G ∩ M ⊆ N} ∈ S :=
          ⟨fun N ⟨hN, M, hM, hGMN⟩ => ⟨hN, (hGm M hM).mono hGMN⟩,
            fun N₁ ⟨h₁, M₁, hM₁, s₁⟩ N₂ ⟨h₂, M₂, hM₂, s₂⟩ =>
              ⟨h₁.inter h₂, M₁ ∩ M₂, hm.2 _ hM₁ _ hM₂,
                fun y hy => ⟨s₁ ⟨hy.1, hy.2.1⟩, s₂ ⟨hy.1, hy.2.2⟩⟩⟩⟩
        exact hmax.2 hm' (fun M hM => ⟨(hm.1 M hM).1, M, hM, inter_subset_right⟩)
          ⟨hG, _, hCm, inter_subset_left⟩
      exists_small := ⟨C, hC, hCm⟩ }
  obtain ⟨t, htP, hqt⟩ := hcov (show (⟨m, hW⟩ : Wallman H κ) ∈ _ from hCm)
  obtain ⟨U, hU, rfl⟩ := hPB htP
  have hUm : Uᶜ ∈ m := hW.mem_of_subset
    (hxm ⟨{U}, singleton_subset_iff.2 ⟨hU, htP⟩, finite_singleton _, rfl⟩)
    hU.isClosed_compl (inter_subset_right.trans (biInter_subset_of_mem rfl))
  exact (notMem_basicOpen_iff (κ := κ) hU).2 hUm hqt

/-- The extension is κ-bounded. The union of the chosen witnesses for a small family
of points is still small. -/
theorem kappaBounded (hκ : ℵ₀ ≤ κ) : KappaBounded κ (Wallman H κ) := by
  intro S hS
  choose C hC hCp using fun p : S ↦ p.val.property.exists_small
  have hK := isCompact_setOf_closure_mem (mk_iUnion_small hκ hS hC)
  refine hK.of_isClosed_subset isClosed_closure
    (closure_minimal ?_ (isClosed_setOf_mem isClosed_closure))
  intro p hp
  exact p.property.mem_of_subset (hCp ⟨p, hp⟩) isClosed_closure
    (closure_mono (subset_iUnion C ⟨p, hp⟩))

/-- Countable compactness in the original case. -/
instance instCountablyCompactSpace : CountablyCompactSpace (Wallman H) :=
  (kappaBounded le_rfl).countablyCompactSpace le_rfl

variable (hκ : ℵ₀ ≤ κ)
include hκ

/-- For `H` a `T₁` space and `x ∈ H`, the closed sets containing `x` form a Wallman point. -/
theorem isWallmanPoint_setOf_mem [T1Space H] (x : H) :
    IsWallmanPoint H {F | IsClosed F ∧ x ∈ F} κ where
  isClosed_of_mem _ hF := hF.1
  empty_notMem h := notMem_empty x h.2
  inter_mem _ hF _ hG := ⟨hF.1.inter hG.1, hF.2, hG.2⟩
  mem_of_forall_nonempty G hG h := by
    refine ⟨hG, ?_⟩
    obtain ⟨y, hyG, rfl⟩ := h {x} ⟨isClosed_singleton, rfl⟩
    exact hyG
  exists_small := ⟨{x}, (Cardinal.le_aleph0_iff_set_countable.2 (countable_singleton x)).trans hκ,
    isClosed_closure, subset_closure rfl⟩

variable (H) in
/-- The canonical map `H → Wallman H κ`, `x ↦ {F closed | x ∈ F}`, for `H` a `T₁` space. -/
def embed [T1Space H] (h : ℵ₀ ≤ κ) (x : H) : Wallman H κ :=
  ⟨_, isWallmanPoint_setOf_mem h x⟩

/-- The preimage of `⟨U⟩` under `embed` is `U`, for `U` open. -/
theorem embed_preimage_basicOpen [T1Space H] {U : Set H} :
    embed H hκ ⁻¹' basicOpen κ U = U := by
  ext x
  exact ⟨fun ⟨_, ⟨_, hxF⟩, hFU⟩ => hFU hxF,
    fun hx => ⟨{x}, ⟨isClosed_singleton, rfl⟩, singleton_subset_iff.2 hx⟩⟩

/-- The canonical map `H → Wallman H κ` is continuous. -/
theorem continuous_embed [T1Space H] : Continuous (embed H hκ) := by
  refine (isTopologicalBasis (κ := κ)).continuous_iff.2 ?_
  rintro _ ⟨U, hU, rfl⟩
  rwa [embed_preimage_basicOpen hκ]

/-- The canonical map `H → Wallman H κ` is injective. -/
theorem embed_injective [T1Space H] : Function.Injective (embed H hκ) := by
  intro x y hxy
  have : {x} ∈ (embed H hκ y).val := hxy ▸ ⟨isClosed_singleton, rfl⟩
  exact this.2.symm

/-- The canonical map `H → Wallman H κ` has dense range. -/
theorem denseRange_embed [T1Space H] : DenseRange (embed H hκ) := by
  refine (isTopologicalBasis (κ := κ)).dense_iff.2 ?_
  rintro _ ⟨U, hU, rfl⟩ ⟨p, F, hFp, hFU⟩
  obtain ⟨x, hx⟩ := p.property.nonempty_of_mem hFp
  exact ⟨embed H hκ x, ⟨{x}, ⟨isClosed_singleton, rfl⟩, singleton_subset_iff.2 (hFU hx)⟩, x, rfl⟩

end Wallman

end TopologyByExample.BardylaOsipov
