/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlmostDisjointMotion.Selection
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.Spectral.Prespectral
import Mathlib.Tactic

/-!
# The topology of an almost disjoint system and a reserved set

Given an almost disjoint system, a reserved set and a filter, the basic closed sets are the unions
of finitely many points, finitely many members of the system and one subset of the reserved set
whose complement belongs to the filter. We compute the properties of the resulting space.

The argument adapts parts of `MotionFrame` and `MotionSpace`, written by Claude Opus 5.6
(Anthropic's AI model) working under the direction of Deklan Webster.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver. Reorganised as a library module by Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace
open scoped Pointwise

namespace TopologyByExample.AlmostDisjointMotion

noncomputable section

namespace Reserve

open Schedules

variable {G X : Type} [Group G] [MulAction G X] {Φ : Relative G X}
  {𝒟 : Set (Set X)} {E : Set X}

variable (H : Protected Φ 𝒟 E)
include H

theorem inter_finite {C : Set X} (hc : Small 𝒟 C) : (C ∩ E).Finite := by
  obtain ⟨F, W, hF, hW, h1, rfl⟩ := hc
  rw [union_inter_distrib_right, sUnion_eq_biUnion, iUnion₂_inter]
  exact (hF.inter_of_left _).union (hW.biUnion fun D hD ↦ H.sparse D (h1 hD))

theorem outside {C : Set X} (hc : Small 𝒟 C) : ∃ x ∉ C, x ∉ E := by
  obtain ⟨a, ha, b, hb, hab⟩ := H.sys.co _ hc
  obtain ⟨g, h0, -, hg⟩ := H.sys.move C hc a ha b hb 0
  obtain ⟨n, hn⟩ := Φ.exh g
  have hsmall := hc.union (small_of_finite _ (H.fix g))
  obtain ⟨c, h1, d, h2, h3⟩ := H.sys.co _ hsmall
  obtain ⟨w, -, hw, hwc⟩ := H.sys.move _ hsmall c h1 d h2 0
  obtain ⟨m, hm⟩ := Φ.exh w
  obtain ⟨x, -, hs⟩ := Φ.rich (max n m) ⊥ bot_le bot_le ∅ finite_empty
  have hx : x ∉ C ∪ {x ∈ E | g • x ≠ Φ.ret 0 g • x} := by
    intro e
    have hw' := Subgroup.mem_bot.1 ((hs w (Φ.mono (le_max_right n m) hm)).1 (hw x e))
    rw [hw', one_smul] at hwc
    contradiction
  refine ⟨x, fun e ↦ hx (.inl e), fun h ↦ hx (.inr ⟨h, ?_⟩)⟩
  rw [h0, one_smul]
  intro e
  rw [Subgroup.mem_bot.1 ((hs g (Φ.mono (le_max_left n m) hn)).1 e), one_smul] at hg
  contradiction

omit H

/-! ### Opening complements of small subsets of the reserve -/

variable {F : Filter X}

/-- A subset of the reserved set whose complement belongs to the filter. -/
def Thin (E : Set X) (F : Filter X) (A : Set X) : Prop :=
  A ⊆ E ∧ Aᶜ ∈ F

theorem Thin.sub {A A' : Set X} (ha : Thin E F A) (h : A' ⊆ A) : Thin E F A' :=
  ⟨h.trans ha.1, mem_of_superset ha.2 (compl_subset_compl.2 h)⟩

theorem Thin.union {A A' : Set X} (ha : Thin E F A) (ha' : Thin E F A') :
    Thin E F (A ∪ A') :=
  ⟨union_subset ha.1 ha'.1, by rw [compl_union]; exact inter_mem ha.2 ha'.2⟩

theorem thin_empty : Thin E F ∅ := ⟨empty_subset _, by simp⟩

/-- The topology whose closed sets are the intersections of unions of a small set and a thin set. -/
@[instance_reducible]
def motionTopology (𝒟 : Set (Set X)) (E : Set X) (F : Filter X) : TopologicalSpace X where
  IsOpen U := ∀ x ∈ U, ∃ C A, Small 𝒟 C ∧ Thin E F A ∧ x ∉ C ∪ A ∧ (C ∪ A)ᶜ ⊆ U
  isOpen_univ _ _ :=
    ⟨∅, ∅, small_of_finite 𝒟 finite_empty, thin_empty, by simp, subset_univ _⟩
  isOpen_inter U V hU hV x hx := by
    obtain ⟨C, A, h1, h2, h3, h4⟩ := hU x hx.1
    obtain ⟨C', A', h5, h6, h7, h8⟩ := hV x hx.2
    refine ⟨C ∪ C', A ∪ A', h1.union h5, h2.union h6, ?_⟩
    rw [union_union_union_comm]
    exact ⟨fun h ↦ h.elim h3 h7, fun y hy ↦
      ⟨h4 fun h ↦ hy (.inl h), h8 fun h ↦ hy (.inr h)⟩⟩
  isOpen_sUnion 𝒰 h𝒰 x := by
    rintro ⟨U, hU, hx⟩
    obtain ⟨C, A, h1, h2, h3, h4⟩ := h𝒰 U hU x hx
    exact ⟨C, A, h1, h2, h3, h4.trans (subset_sUnion_of_mem hU)⟩

variable [t : TopologicalSpace X] (ht : t = motionTopology 𝒟 E F)

include ht

theorem closed_union {C A : Set X} (hC : Small 𝒟 C) (hA : Thin E F A) : IsClosed (C ∪ A) := by
  subst ht
  exact @IsClosed.mk X (motionTopology 𝒟 E F) _ fun _ hx ↦ ⟨C, A, hC, hA, hx, subset_rfl⟩

theorem closed_old {C : Set X} (hC : Small 𝒟 C) : IsClosed C := by
  simpa only [union_empty] using closed_union ht hC thin_empty

theorem closed_thin {A : Set X} (hA : Thin E F A) : IsClosed A := by
  simpa only [empty_union] using closed_union ht (small_of_finite _ finite_empty) hA

theorem cover {A : Set X} (hA : IsClosed A) {x : X} (hx : x ∉ A) :
    ∃ C L, Small 𝒟 C ∧ Thin E F L ∧ x ∉ C ∪ L ∧ A ⊆ C ∪ L := by
  subst ht
  obtain ⟨C, L, h1, h2, h3, h4⟩ := hA.isOpen_compl x hx
  exact ⟨C, L, h1, h2, h3, compl_subset_compl.1 h4⟩

theorem thin_compact {A K : Set X} (hA : Thin E F A) (hK : IsCompact K) :
    (K ∩ A).Finite := by
  classical
  have h1 : IsCompact (K ∩ A) := hK.inter_right (closed_thin ht hA)
  let U (x : X) := (A \ {x})ᶜ
  have ho (x : X) : IsOpen (U x) := (closed_thin ht (hA.sub sdiff_subset)).isOpen_compl
  obtain ⟨s, hs⟩ := h1.elim_finite_subcover U ho (fun x _ ↦ mem_iUnion.2 ⟨x, fun e ↦ e.2 rfl⟩)
  refine s.finite_toSet.subset fun x hx ↦ ?_
  obtain ⟨y, hy, he⟩ := mem_iUnion₂.1 (hs hx)
  exact (show x = y from by_contra fun e ↦ he ⟨hx.2, e⟩) ▸ hy

include H

omit ht t in
theorem finite_trace {C A D : Set X} (hc : Small 𝒟 C) (ha : Thin E F A) (hd : D ∈ 𝒟)
    {x : X} (hx : x ∈ D) (hn : x ∉ C ∪ A) : (D ∩ (C ∪ A)).Finite := by
  rw [inter_union_distrib_left]
  refine Set.Finite.union ?_ ((H.sparse D hd).subset (inter_subset_inter_right D ha.1))
  obtain ⟨F', W, hF, hW, h1, rfl⟩ := hc
  rw [inter_union_distrib_left, sUnion_eq_biUnion, inter_iUnion₂]
  refine (hF.inter_of_right D).union (hW.biUnion fun D' hD' ↦ H.sys.ad D hd D' (h1 hD') ?_)
  rintro rfl
  exact hn (.inl (.inr ⟨D, hD', hx⟩))

/-- A set is compact if it meets the closed subsets of the reserved set in finite sets. -/
theorem compact_of_thin {K : Set X} (hke : ∀ A, Thin E F A → (K ∩ A).Finite) : IsCompact K := by
  have step (K : Set X)
      (hK : ∀ x ∈ K, ∀ C A, Small 𝒟 C → Thin E F A → x ∉ C ∪ A →
        ∀ K' ⊆ K ∩ (C ∪ A), IsCompact K') : IsCompact K := by
    rcases K.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
    · exact isCompact_empty
    refine isCompact_of_finite_subcover fun {ι} U hU hKU ↦ ?_
    classical
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hKU hx)
    obtain ⟨C, A, hC, hA, hxC, h1⟩ := cover ht (hU i).isClosed_compl (notMem_compl_iff.2 hi)
    obtain ⟨s, hs⟩ := (hK x hx C A hC hA hxC (K \ U i) fun y hy ↦
      ⟨hy.1, h1 hy.2⟩).elim_finite_subcover U hU (sdiff_subset.trans hKU)
    refine ⟨insert i s, fun y hy ↦ ?_⟩
    by_cases h2 : y ∈ U i
    · exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_self i s, h2⟩
    · obtain ⟨j, hj, h3⟩ := mem_iUnion₂.1 (hs ⟨hy, h2⟩)
      exact mem_iUnion₂.2 ⟨j, Finset.mem_insert_of_mem hj, h3⟩
  have h1 (D : Set X) (hD : D ∈ 𝒟) (K : Set X) (hK : K ⊆ D) : IsCompact K :=
    step K fun x hx C A hC hA hxC K' hK' ↦ ((finite_trace H hC hA hD (hK hx) hxC).subset
      (hK'.trans (inter_subset_inter_left (C ∪ A) hK))).isCompact
  refine step K fun x _ C A hC hA _ K' hK' ↦ ?_
  obtain ⟨F', W, hF, hW, h2, rfl⟩ := hC
  have h3 : K' = ((K' ∩ F') ∪ ⋃ D ∈ W, K' ∩ D) ∪ K' ∩ A := by
    rw [← inter_iUnion₂, ← inter_union_distrib_left, ← sUnion_eq_biUnion,
      ← inter_union_distrib_left]
    exact (inter_eq_left.2 (hK'.trans inter_subset_right)).symm
  rw [h3]
  exact ((hF.inter_of_right K').isCompact.union (hW.isCompact_biUnion fun D hD ↦
    h1 D (h2 hD) _ inter_subset_right)).union ((hke A hA).subset
      (inter_subset_inter_left A (hK'.trans inter_subset_left))).isCompact

theorem compact {K : Set X} (hke : (K ∩ E).Finite) : IsCompact K :=
  compact_of_thin H ht fun _ hA ↦ hke.subset (inter_subset_inter_right K hA.1)

theorem subset_closed {A D : Set X} (hD : D ∈ 𝒟) (hA : IsClosed A)
    (h : (D ∩ A).Infinite) : D ⊆ A := by
  intro x hx
  by_contra hxA
  obtain ⟨C, L, hc, hl, hn, hAC⟩ := cover ht hA hxA
  exact h ((finite_trace H hc hl hD hx hn).subset (inter_subset_inter_right D hAC))

theorem image_member (f : X ≃ₜ X) {D : Set X} (hD : D ∈ 𝒟) : f '' D ∈ 𝒟 := by
  have hDc := closed_old ht (small_of_mem hD)
  have hhD : IsClosed (f '' D) := f.isClosedMap D hDc
  obtain ⟨a, ha, -⟩ := H.sys.co D (small_of_mem hD)
  obtain ⟨C, A, ⟨M, W, hM, hW, h1, rfl⟩, hA, -, h2⟩ :=
    cover ht hhD (x := f a) fun ⟨b, hb, hba⟩ ↦ ha (f.injective hba ▸ hb)
  have hinf : (f '' D).Infinite := (H.sys.inf D hD).image f.injective.injOn
  have hAf := thin_compact ht hA ((compact H ht (H.sparse D hD)).image f.continuous)
  obtain ⟨D', hD', h3⟩ : ∃ D' ∈ W, (f '' D ∩ D').Infinite := by
    by_contra! hno
    refine hinf ((((hM.inter_of_right (f '' D)).union
      (hW.biUnion fun D' hD' ↦ hno D' hD')).union hAf).subset fun x hx ↦ ?_)
    rcases h2 hx with (h4 | ⟨D', hD', h4⟩) | h4
    · exact .inl (.inl ⟨hx, h4⟩)
    · exact .inl (.inr (mem_biUnion hD' ⟨hx, h4⟩))
    · exact .inr ⟨hx, h4⟩
  have h4 : D' ⊆ f '' D := subset_closed H ht (h1 hD') hhD (inter_comm _ _ ▸ h3)
  have h5 : D ⊆ f ⁻¹' D' := by
    refine subset_closed H ht hD ((closed_old ht (small_of_mem (h1 hD'))).preimage
      f.continuous) ?_
    refine Infinite.of_image f (h3.mono ?_)
    rintro _ ⟨⟨x, hx, rfl⟩, h6⟩
    exact ⟨x, ⟨hx, h6⟩, rfl⟩
  rw [(image_subset_iff.2 h5).antisymm h4]
  exact h1 hD'


/-- The filter is invariant under the first finite group. -/
def Invariant (Φ : Relative G X) (F : Filter X) : Prop :=
  ∀ g ∈ Φ.lev 0, ∀ A ∈ F, (fun x ↦ g • x) ⁻¹' A ∈ F

variable (hi : Invariant Φ F)
include hi

theorem closed_moved (g : G) {C A : Set X} (hC : Small 𝒟 C) (hA : Thin E F A) :
    IsClosed (g • (C ∪ A)) := by
  have hC' : Small 𝒟 (g • C) := by
    obtain ⟨M, W, hM, hW, h1, rfl⟩ := hC
    refine ⟨g • M, (g • ·) '' W, hM.smul_set, hW.image _, ?_, ?_⟩
    · rintro _ ⟨D, hD, rfl⟩
      exact H.sys.inv g D (h1 hD)
    · rw [smul_set_union, sUnion_image, sUnion_eq_biUnion, smul_set_iUnion₂]
  rw [smul_set_union]
  let B := g • A
  let k := Φ.ret 0 g
  have h1 : (B \ (k • A)).Finite := by
    refine ((H.fix g).smul_set (a := g)).subset ?_
    rintro _ ⟨⟨x, hx, rfl⟩, hn⟩
    exact smul_mem_smul_set ⟨hA.1 hx, fun e ↦ hn
      (show g • x ∈ k • A from ⟨x, hx, e.symm⟩)⟩
  have hk : k ∈ Φ.lev 0 := Φ.ret_mem 0 g
  have h2 : Thin E F (k • A) := by
    refine ⟨?_, mem_of_superset (hi k⁻¹ (inv_mem hk) _ hA.2) ?_⟩
    · rintro _ ⟨x, hx, rfl⟩
      exact H.inv _ hk _ (hA.1 hx)
    · exact fun x hx h ↦ hx (mem_smul_set_iff_inv_smul_mem.1 h)
  have h3 := closed_union ht (hC'.union (small_of_finite _ h1))
    (h2.sub (show B ∩ k • A ⊆ _ from inter_subset_right))
  rwa [union_assoc, sdiff_union_inter] at h3

theorem continuous_moved (g : G) : Continuous (fun x : X ↦ g • x) := by
  refine continuous_def.2 fun U hU ↦ isOpen_iff_forall_mem_open.2 fun x hx ↦ ?_
  obtain ⟨C, A, hC, hA, hn, hsub⟩ :=
    cover ht hU.isClosed_compl (x := g • x) (notMem_compl_iff.2 hx)
  refine ⟨(g⁻¹ • (C ∪ A))ᶜ, ?_, (closed_moved H ht hi g⁻¹ hC hA).isOpen_compl, ?_⟩
  · intro y hy
    change g • y ∈ U
    exact notMem_compl_iff.1 fun h ↦ hy (by
      rw [mem_smul_set_iff_inv_smul_mem, inv_inv]; exact hsub h)
  · rwa [mem_compl_iff, mem_smul_set_iff_inv_smul_mem, inv_inv]

/-- The homeomorphism given by a group element. -/
def moved (H : Protected Φ 𝒟 E) (ht : t = motionTopology 𝒟 E F) (hi : Invariant Φ F)
    (g : G) : X ≃ₜ X where
  toEquiv := MulAction.toPerm g
  continuous_toFun := continuous_moved H ht hi g
  continuous_invFun := continuous_moved H ht hi g⁻¹

omit hi in
theorem group_action (hr : Rigid G 𝒟) (f : X ≃ₜ X) : ∃ g : G, ∀ p, f p = g • p :=
  hr f.toEquiv fun _ hD ↦ image_member H ht f hD

theorem two_transitive : StronglyTwoHomogeneousSpace X := by
  refine ⟨fun x y z w hxy hzw ↦ ?_⟩
  obtain ⟨g, hg, -⟩ := H.move ∅ (small_of_finite _ finite_empty) x (notMem_empty _)
    z (notMem_empty _)
  have hy : g • y ≠ z := fun e ↦ hxy (MulAction.injective g (hg.trans e.symm))
  obtain ⟨k, hk, hf, -⟩ := H.move {z} (small_of_finite _ (finite_singleton z))
    (g • y) hy w hzw.symm
  refine ⟨moved H ht hi (k * g), ?_, ?_⟩
  · change (k * g) • x = z
    rw [mul_smul, hg, hf _ rfl]
  · exact (mul_smul k g y).trans hk

theorem slh : StronglyLocallyHomogeneousSpace X := by
  refine ⟨fun x W hW hx ↦ ?_⟩
  obtain ⟨C, A, hC, hA, hn, hsub⟩ := cover ht hW.isClosed_compl (notMem_compl_iff.2 hx)
  refine ⟨(C ∪ A)ᶜ, (closed_union ht hC hA).isOpen_compl, hn, compl_subset_comm.1 hsub,
    fun a ha b hb ↦ ?_⟩
  obtain ⟨g, hg, hf, he⟩ := H.move C hC a (fun h ↦ ha (.inl h)) b (fun h ↦ hb (.inl h))
  refine ⟨moved H ht hi g, hg, fun z hz ↦ ?_⟩
  rcases notMem_compl_iff.1 hz with h | h
  · exact hf z h
  · exact he z (hA.1 h) (fun e ↦ ha (.inr (e ▸ h))) (fun e ↦ hb (.inr (e ▸ h)))

omit hi

theorem nonempty_inter {U V : Set X} (hU : IsOpen U) (hV : IsOpen V)
    (hu : U.Nonempty) (hv : V.Nonempty) : (U ∩ V).Nonempty := by
  obtain ⟨C, A, hC, hA, -, h1⟩ := cover ht hU.isClosed_compl (notMem_compl_iff.2 hu.some_mem)
  obtain ⟨B, L, hB, hL, -, h2⟩ := cover ht hV.isClosed_compl (notMem_compl_iff.2 hv.some_mem)
  obtain ⟨x, hx, he⟩ := outside H (hC.union hB)
  exact ⟨x, notMem_compl_iff.1 (fun h ↦ (h1 h).elim (fun e ↦ hx (.inl e)) (fun e ↦ he (hA.1 e))),
    notMem_compl_iff.1 (fun h ↦ (h2 h).elim (fun e ↦ hx (.inr e)) (fun e ↦ he (hL.1 e)))⟩

theorem not_t2 : ¬T2Space X := by
  intro h
  obtain ⟨a, -, b, -, hab⟩ := H.sys.co ∅ (small_of_finite _ finite_empty)
  obtain ⟨U, V, hU, hV, ha, hb, hd⟩ := t2_separation hab
  exact (nonempty_inter H ht hU hV ⟨a, ha⟩ ⟨b, hb⟩).ne_empty (disjoint_iff_inter_eq_empty.1 hd)


theorem not_cdh [Countable X] : ¬CountableDenseHomogeneousSpace X := by
  intro h
  obtain ⟨a, -, b, -, hab⟩ := H.sys.co ∅ (small_of_finite _ finite_empty)
  have hd : Dense ({a}ᶜ : Set X) :=
    dense_iff_inter_open.2 fun U hU hu ↦ nonempty_inter H ht hU
      (closed_old ht (small_of_finite _ (finite_singleton a))).isOpen_compl hu ⟨b, hab.symm⟩
  obtain ⟨f, hf⟩ := h.out Set.univ {a}ᶜ countable_univ dense_univ (to_countable _) hd
  have h1 : a ∈ ({a}ᶜ : Set X) := hf ▸ ⟨f.symm a, mem_univ _, f.apply_symm_apply _⟩
  exact h1 rfl

theorem fixed (hr : Rigid G 𝒟)
    (hfix : ∀ g : G, ∃ x : X, g • x = x) : HomeomorphismFixedPointProperty X := by
  refine ⟨fun f ↦ ?_⟩
  obtain ⟨g, hg⟩ := group_action H ht hr f
  obtain ⟨x, hx⟩ := hfix g
  exact ⟨x, (hg x).trans hx⟩

theorem countable_group (hr : Rigid G 𝒟) : CountableHomeomorphismGroup X := by
  have := Φ.countable
  choose g hg using group_action H ht hr
  refine ⟨Injective.countable (f := g) fun f k e ↦ Homeomorph.ext fun p ↦ ?_⟩
  rw [hg f, hg k, e]

theorem periodic (hr : Rigid G 𝒟) : TorsionHomeomorphismGroup X := by
  refine ⟨fun f ↦ ?_⟩
  obtain ⟨g, hg⟩ := group_action H ht hr f
  obtain ⟨n, hn⟩ := Φ.exh g
  have hfin : Finite (Φ.lev n) := (Φ.fin n).to_subtype
  obtain ⟨m, hm, h1⟩ := (isOfFinOrder_of_finite (⟨g, hn⟩ : Φ.lev n)).exists_pow_eq_one
  refine ⟨m, hm, funext fun p ↦ ?_⟩
  have h2 : (f : X → X) = (g • ·) := funext hg
  rw [h2, smul_iterate_apply, show g ^ m = 1 from congrArg Subtype.val h1, one_smul]
  rfl

theorem prespectral (hF : F = ⊥) : PrespectralSpace X := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) (fun x U hx hU ↦ ?_)⟩
  have h : Thin E F (E \ {x}) := ⟨sdiff_subset, by simp [hF]⟩
  refine ⟨U \ (E \ {x}), ⟨hU.sdiff (closed_thin ht h), compact H ht ?_⟩,
    ⟨hx, fun e ↦ e.2 rfl⟩, sdiff_subset⟩
  exact (finite_singleton x).subset fun y hy ↦ by_contra fun e ↦ hy.1.2 ⟨hy.2, e⟩

/-- If only the empty subset of the reserved set is added, then every set is compact. -/
theorem compact_of_top (hF : F = ⊤) (K : Set X) : IsCompact K := by
  refine compact_of_thin H ht fun A hA ↦ ?_
  have h : Aᶜ = univ := mem_top.1 (hF ▸ hA.2)
  rw [compl_univ_iff.1 h, inter_empty]
  exact finite_empty

theorem prespectral_of_top (hF : F = ⊤) : PrespectralSpace X :=
  ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) fun _ U hx hU ↦
    ⟨U, ⟨hU, compact_of_top H ht hF U⟩, hx, subset_rfl⟩⟩

end Reserve

end

end TopologyByExample.AlmostDisjointMotion
