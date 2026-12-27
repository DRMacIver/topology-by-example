/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Graft
public import TopologyByExample.Forcing.Miller.PPointChoice
public import TopologyByExample.Forcing.Miller.Proper
public import TopologyByExample.Forcing.PPoint.Limit
public import TopologyByExample.Forcing.PPoint.LimitGenerate
public import TopologyByExample.Forcing.PPoint.Proper

/-!
# Miller forcing preserves P-points

One of the two approximation colours is dense below some condition. The fusion of a branching family
of conditions gives a refinement where every bit in an ultrafilter set is decided densely in that
colour. So the ultrafilter still generates an ultrafilter in the extension, and since the forcing
is proper it is a P-point there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### Fusion along a branching family of Miller conditions

Take the prefixes of all stems reached by following the selected
steps. Every split of the resulting tree is a reached stem, since two
paths with incomparable endpoints must have diverged at an earlier
state. -/

namespace MillerPPoint

variable {R S T C V W k r s v w : ZFSet.{u}}
  {E : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- Prefixes of stems in the family. -/
def fusion (T C : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ ∃ R ∈ C, ∃ r ∈ R, IsMillerStem R r ∧ t ⊆ r) T

/-- Each state has unboundedly many choices of next child. -/
def Branching (C : ZFSet.{u}) (E : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ R ∈ C, ∀ m ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, m ∈ k ∧ ∃ V ∈ C, E R k V

private theorem fork_bound {i j : ZFSet.{u}} (hr : r ∈ finSeqs ZFSet.omega)
    (hs : s ∈ finSeqs ZFSet.omega) (hv : v ∈ finSeqs ZFSet.omega)
    (hw : w ∈ finSeqs ZFSet.omega) (hrv : r ⊆ v) (hrw : r ⊆ w)
    (hi : snoc s i ⊆ v) (hj : snoc s j ⊆ w) (hne : i ≠ j) : r ⊆ s := by
  by_contra hn
  have hsr := (finSeqs_prefix_linear hs hr hv (fun _ hx ↦ hi (subset_snoc _ _ hx))
    hrv).resolve_right hn
  obtain ⟨-, h⟩ := exists_snoc_subset_of_ssubset hs hr hsr (fun he ↦ hn (he ▸ fun _ hx ↦ hx))
  exact hne ((snoc_index_eq_of_subset hv hi (fun _ hx ↦ hrv (h hx))).trans
    (snoc_index_eq_of_subset hw (fun _ hx ↦ hrw (h hx)) hj))

namespace Family

variable (h : Family M T C E)
include h

theorem fusion_mem : fusion T C ∈ M := by
  refine sep_mem_of_definable ?_ (h.tree h.root).1
  exact DefinablePred.bex_const trans h.internal (DefinablePred.bex trans 0
    ((DefinablePred.millerStem 1 0).and (PureDelta0.subset 2 0).toDefinablePred))

theorem mem_fusion_iff :
    v ∈ fusion T C ↔ ∃ R ∈ C, ∃ r, IsMillerStem R r ∧ v ⊆ r ∧ v ∈ finSeqs ZFSet.omega := by
  constructor
  · intro hv
    obtain ⟨ht, R, hr, r, -, hs, hv⟩ := ZFSet.mem_sep.mp hv
    exact ⟨R, hr, r, hs, hv, (h.tree h.root).2.1 ht⟩
  rintro ⟨R, hr, r, hs, hv, hf⟩
  exact ZFSet.mem_sep.mpr ⟨h.below (h.path hr) ((h.tree hr).prefix_mem hs.1 hf hv),
    R, hr, r, hs.1, hs, hv⟩

theorem stem_mem (hr : R ∈ C) (hs : IsMillerStem R r) : r ∈ fusion T C :=
  h.mem_fusion_iff.mpr ⟨R, hr, r, hs, fun _ hx ↦ hx, (h.tree hr).2.1 hs.1⟩

theorem split (hb : Branching C E) (hr : R ∈ C) (hs : IsMillerStem R r) :
    MillerSplit (fusion T C) r := by
  intro m hm
  obtain ⟨k, hk, hmk, V, hv, he⟩ := hb R hr m hm
  obtain ⟨v, ht⟩ := (h.tree hv).exists_stem
  exact ⟨k, hk, hmk, h.mem_fusion_iff.mpr ⟨V, hv, v, ht,
    (h.step he).child (h.tree hr) (h.tree hv) hs ht,
    snoc_mem_finSeqs ((h.tree hr).2.1 hs.1) hk⟩⟩

theorem fork {i j : ZFSet.{u}} (hr : r ∈ fusion T C) (hi : snoc r i ∈ fusion T C)
    (hj : snoc r j ∈ fusion T C) (hne : i ≠ j) : ∃ R ∈ C, IsMillerStem R r := by
  have hr' := (h.tree h.root).2.1 (ZFSet.mem_sep.mp hr).1
  obtain ⟨V, hv, v, hv', hvi, -⟩ := h.mem_fusion_iff.mp hi
  obtain ⟨W, hw, w, hw', hwj, -⟩ := h.mem_fusion_iff.mp hj
  have hvf := (h.tree hv).2.1 hv'.1
  have hwf := (h.tree hw).2.1 hw'.1
  rcases h.compare (h.path hv) (h.path hw) hv' hw' with p | p | ⟨R, hR, s, hs, a, b, hn, ha, hb⟩
  · have hsub := hw'.subset_of_tree_subset (h.tree hv).2.1 (h.below p) hv'
    exact (hne (snoc_index_eq_of_subset hwf (fun _ hx ↦ hsub (hvi hx)) hwj)).elim
  · have hsub := hv'.subset_of_tree_subset (h.tree hw).2.1 (h.below p) hw'
    exact (hne (snoc_index_eq_of_subset hvf hvi (fun _ hx ↦ hsub (hwj hx)))).elim
  have hsf := (h.tree hR).2.1 hs.1
  have hrs := fork_bound hr' hsf hvf hwf (fun _ hx ↦ hvi (subset_snoc _ _ hx))
    (fun _ hx ↦ hwj (subset_snoc _ _ hx)) ha hb hn
  have hsr := fork_bound hsf hr' hvf hwf (fun _ hx ↦ ha (subset_snoc _ _ hx))
    (fun _ hx ↦ hb (subset_snoc _ _ hx)) hvi hwj hne
  have he : r = s := ZFSet.ext fun _ ↦ ⟨fun hx ↦ hrs hx, fun hx ↦ hsr hx⟩
  exact ⟨R, hR, he.symm ▸ hs⟩

theorem fused (hb : Branching C E) : IsMillerTree M (fusion T C) := by
  have ht := h.tree h.root
  refine ⟨h.fusion_mem, fun _ hx ↦ ht.2.1 (ZFSet.mem_sep.mp hx).1, ?_, ?_, ?_, ?_⟩
  · obtain ⟨r, hr⟩ := ht.exists_stem
    exact h.mem_fusion_iff.mpr ⟨T, h.root, r, hr, ZFSet.empty_subset _, empty_mem_finSeqs_omega⟩
  · intro x hx y hy hxy
    obtain ⟨R, hr, r, hs, hxr, -⟩ := h.mem_fusion_iff.mp hx
    exact h.mem_fusion_iff.mpr ⟨R, hr, r, hs, fun _ hz ↦ hxr (hxy hz), hy⟩
  · intro x hx
    obtain ⟨R, hr, r, hs, hxr, -⟩ := h.mem_fusion_iff.mp hx
    exact ⟨r, h.stem_mem hr hs, hxr, h.split hb hr hs⟩
  intro x hx i _ j _ hne hxi hxj
  obtain ⟨R, hr, hs⟩ := h.fork hx hxi hxj hne
  exact h.split hb hr hs

theorem cone_subset (hr : R ∈ C) (hs : IsMillerStem R r) :
    millerSubtree (fusion T C) r ⊆ R := by
  intro x hx
  obtain ⟨hx, hxr⟩ := ZFSet.mem_sep.mp hx
  obtain ⟨V, hv, v, ht, hxv, hf⟩ := h.mem_fusion_iff.mp hx
  rcases hxr with hxr | hrx
  · exact (h.tree hr).prefix_mem hs.1 hf hxr
  exact h.below (h.follows hr hv hs ht (fun _ hz ↦ hxv (hrx hz)))
    ((h.tree hv).prefix_mem ht.1 hf hxv)

end Family

end MillerPPoint

/-! ### Decisions on a fused Miller tree -/

namespace MillerPPoint

open PPointLimit

variable {R T C D A v : ZFSet.{u}} {E : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

namespace Family

variable (h : Family M T C E)

include h

/-- Any split of a subtree of the fusion is the stem of a reachable state. -/
theorem split_state (hs : R ⊆ fusion T C)
    (hv : v ∈ R) (hsp : MillerSplit R v) : ∃ V ∈ C, IsMillerStem V v := by
  obtain ⟨i, hi, -, hvi⟩ := hsp _ ZFSet.omega_zero
  obtain ⟨j, -, hij, hvj⟩ := hsp i hi
  exact h.fork (hs hv) (hs hvi) (hs hvj) (fun he ↦ ZFSet.mem_irrefl j (he ▸ hij))

/-- If each step covers A up to the length of the preceding stem,
positive decisions for all bits in A are dense below the fusion. -/
theorem dense (hd : Table (millerPoset M) D) (ha : A ⊆ ZFSet.omega)
    (hc : ∀ U ∈ C, ∀ k ∈ ZFSet.omega, ∀ V ∈ C, E U k V →
      ∀ u, IsMillerStem U u → Covers D V A (dom u)) :
    ∀ i ∈ A, ∀ R, (millerPoset M).Le R (fusion T C) →
      ∃ W, (millerPoset M).Le W R ∧ ZFSet.pair W i ∈ D := by
  intro i hi R hr
  obtain ⟨hR, -, hs⟩ := millerPoset_le_iff.mp hr
  obtain ⟨u, hu, -, hsp, hl⟩ := hR.long_split hR.2.2.1 (ZFSet.omega_succ (ha hi))
  obtain ⟨U, hU, hsu⟩ := h.split_state hs hu hsp
  obtain ⟨j, -, -, hchild⟩ := hsp _ ZFSet.omega_zero
  obtain ⟨v, hv, hsub, hvsp⟩ := hR.exists_split hchild
  obtain ⟨V, hV, hsv⟩ := h.split_state hs hv hvsp
  have huv : u ⊆ v := fun _ hx ↦ hsub (subset_snoc _ _ hx)
  have hne : U ≠ V := by
    rintro rfl
    have he := hsu.unique (h.tree hU).2.1 hsv
    rw [← he] at hsub
    exact snoc_not_subset_self _ _ hsub
  have hv' : (millerPoset M).Le (millerSubtree R v) V :=
    millerPoset_le_iff.mpr ⟨hR.subtree hv, h.tree hV, fun _ hx ↦
      h.cone_subset hV hsv (ZFSet.mem_sep.mpr
        ⟨hs (ZFSet.mem_sep.mp hx).1, (ZFSet.mem_sep.mp hx).2⟩)⟩
  refine ⟨_, millerSubtree_le hR hv, hd.mono hv' ?_⟩
  cases h.follows hU hV hsu hsv huv with
  | nil => exact (hne rfl).elim
  | cons _ hk he tail =>
    exact hd.mono (millerPoset_le_iff.mpr ⟨h.tree hV, h.tree tail.start, h.below tail⟩)
      (hc _ hU _ hk _ tail.start he u hsu i hi (hl (ZFSet.mem_insert _ _)))

end Family

end MillerPPoint

/-! ### Pruning the Miller fusion to cover one ultrafilter set

A state is safe when every bit in the chosen set is covered already or is
promised by its approximation. The simultaneous diagonalization allows
unboundedly many safe transitions covering all the required earlier bits. -/

namespace MillerPPoint

open PPointLimit

variable {U X T C D b A R m : ZFSet.{u}} {E : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- Each required bit belongs to the current approximation or has been decided. -/
def Safe (U D b A R : ZFSet.{u}) : Prop :=
  ∃ B ∈ U, ZFSet.pair R B ∈ b ∧ ∀ i ∈ A, ZFSet.pair R i ∈ D ∨ i ∈ B

theorem definable_safe (hu : U ∈ M) (hd : D ∈ M) (hb : b ∈ M) (ha : A ∈ M) :
    Definable1 M (Safe U D b A) :=
  DefinablePred.bex_const trans hu
    ((Delta0Pred.pair_mem_const trans nonempty hb 1 0).toDefinable.and
      (DefinablePred.ball_const trans ha
        ((Delta0Pred.pair_mem_const trans nonempty hd 2 0).toDefinable.or
          (DefinablePred.mem nonempty 0 1))))

/-- Retain only transitions which decide the required bits below the stem length. -/
def Retain (D A : ZFSet.{u}) (E : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (R k V : ZFSet.{u}) : Prop :=
  E R k V ∧ ∃ r ∈ R, IsMillerStem R r ∧ Covers D V A (dom r)

theorem definable_retain (hd : D ∈ M) (ha : A ∈ M) (he : Definable3 M E) :
    Definable3 M (Retain D A E) :=
  he.and (DefinablePred.bex trans 0 ((DefinablePred.millerStem 1 0).and
    (DefinablePred.ball_const trans ha ((PureDelta0.mem_dom 0 1).toDefinablePred.imp
      (Delta0Pred.pair_mem_const trans nonempty hd 4 0).toDefinable))))

theorem next_safe (hd : Table (millerPoset M) D) (hF : ZFSet.IsFunc X U b)
    (h : Family M T C E) (ha : A ⊆ ZFSet.omega) (hr : R ∈ C) (hs : Safe U D b A R)
    (hf : ∃ Y ∈ U, Frequent U C D b E R Y ∧ AlmostSubset A Y) (hm : m ∈ ZFSet.omega) :
    ∃ k ∈ ZFSet.omega, m ∈ k ∧ ∃ V ∈ C, Safe U D b A V ∧ Retain D A E R k V := by
  obtain ⟨r, hr'⟩ := (h.tree hr).exists_stem
  obtain ⟨Y, -, hy, N, hN, htail⟩ := hf
  have hL := union_mem_of_isOrdinal isOrdinal_omega (ZFSet.omega_succ hm)
    (union_mem_of_isOrdinal isOrdinal_omega (ZFSet.omega_succ hN)
      (finSeqs_dom_mem_omega ((h.tree hr).2.1 hr'.1)))
  obtain ⟨n, hn, hl, B', hb', ⟨k, hk, hnk, V, hv, he, ⟨B, -, hp, hcov⟩, hp'⟩, hB⟩ := hy _ hL
  have hmn : m ∈ n := hl (ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _)))
  have hNn : N ∈ n := hl (ZFSet.mem_union.mpr
    (.inr (ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _)))))
  have hdn : dom r ⊆ n := fun _ hi ↦ hl (ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr hi))))
  have hvr := millerPoset_le_iff.mpr ⟨h.tree hv, h.tree hr, (h.step he).1⟩
  obtain ⟨B₀, -, hp₀, hs⟩ := hs
  have hEq : B₀ = B := (apply_eq_of_mem (isFunction_of_isFunc hF) hp₀).symm.trans
    (apply_eq_of_mem (isFunction_of_isFunc hF) hp)
  subst B₀
  have hc : Covers D V A n := by
    intro i hi hin
    exact (hs i hi).elim (hd.mono hvr) (fun hb ↦ hcov i hb hin)
  refine ⟨k, hk, hnk hmn, V, hv, ⟨B', hb', hp', ?_⟩, he, r, hr'.1, hr',
    fun i hi hir ↦ hc i hi (hdn hir)⟩
  intro i hi
  rcases (isOrdinal_omega.mem (ha hi)).mem_trichotomous (isOrdinal_omega.mem hn) with h | h | h
  · exact .inl (hc i hi h)
  · subst i
    exact .inr (hB _ (htail _ hi hNn) (fun _ hx ↦ hx))
  have hni := (isOrdinal_omega.mem (ha hi)).isTransitive _ h
  exact .inr (hB _ (htail _ hi (hni hNn)) hni)

/-- A convergent family yields a fusion deciding the same colour
densely for all bits in an ultrafilter set. -/
theorem prune (hu : IsPPointIn M U) (hd : Table (millerPoset M) D)
    (hb : b ∈ M) (hF : ZFSet.IsFunc X U b) (hcx : C ⊆ X) (he : Definable3 M E)
    (h : Family M T C E) (hconv : Converges C D b E) :
    ∃ q, (millerPoset M).Le q T ∧ ∃ A ∈ U, ∀ i ∈ A,
      ∀ V, (millerPoset M).Le V q → ∃ W, (millerPoset M).Le W V ∧ ZFSet.pair W i ∈ D := by
  obtain ⟨A, ha, hroot, hsim⟩ := simultaneous hu hd.mem hb hF hcx he h hconv
  have ha' := hu.mem_model ha
  let Y := ZFSet.sep (Safe U D b A) C
  have hy : Y ∈ M := sep_mem_of_definable (definable_safe hu.mem hd.mem hb ha') h.internal
  have ht : T ∈ Y := ZFSet.mem_sep.mpr ⟨h.root, _, apply_mem_codomain hF (hcx h.root),
    pair_apply_mem (isFunction_of_isFunc hF) ((dom_eq_of_isFunc hF).symm ▸ hcx h.root),
    fun _ hi ↦ .inr (hroot hi)⟩
  obtain ⟨C', h', hsub, hcl⟩ := reachable hy ht (fun _ hr ↦ h.tree (ZFSet.mem_sep.mp hr).1)
    (definable_retain hd.mem ha' he) (fun _ _ _ hf ↦ h.step hf.1)
    (fun _ _ _ _ hf hf' ↦ h.det hf.1 hf'.1)
  have hbr : Branching C' (Retain D A E) := by
    intro R hr m hm
    obtain ⟨hr', hs⟩ := ZFSet.mem_sep.mp (hsub hr)
    obtain ⟨k, hk, hl, V, hv, hs', hret⟩ := next_safe hd hF h (hu.subset ha)
      hr' hs (hsim _ hr') hm
    exact ⟨k, hk, hl, V, hcl _ hr _ hk _ (ZFSet.mem_sep.mpr ⟨hv, hs'⟩) hret, hret⟩
  refine ⟨fusion T C', millerPoset_le_iff.mpr ⟨h'.fused hbr, h.tree h.root, ZFSet.sep_subset⟩,
    A, ha, h'.dense hd (hu.subset ha) ?_⟩
  intro R hr k _ V _ hf r hs
  obtain ⟨-, s, -, hs', hc⟩ := hf
  rw [hs.unique (h'.tree hr).2.1 hs']
  exact hc

end MillerPPoint

/-! ### Miller forcing preserves P-points

One of the two approximation colours is dense below some condition.
The fusion argument gives a refinement where every bit in an ultrafilter
set is decided densely in that colour. Properness then preserves the
pseudointersection property of the generated ultrafilter. -/

section

namespace MillerPPoint

open PPointLimit

variable {U T D E : ZFSet.{u}}

/-- Density of one approximation colour suffices to obtain uniform decisions. -/
theorem of_dense (hu : IsPPointIn M U) (hd : Table (millerPoset M) D)
    (ht : T ∈ millerP M)
    (h : ∀ R, (millerPoset M).Le R T → ∃ V, (millerPoset M).Le V R ∧
      ∃ B ∈ U, Approx M D V B) :
    ∃ q, (millerPoset M).Le q T ∧ ∃ A ∈ U, ∀ i ∈ A,
      ∀ V, (millerPoset M).Le V q → ∃ W, (millerPoset M).Le W V ∧ ZFSet.pair W i ∈ D := by
  obtain ⟨P, hp, hp'⟩ := h T (.refl ht)
  let X := ZFSet.sep (fun R ↦ (millerPoset M).Le R T ∧ ∃ B ∈ U, Approx M D R B) (millerP M)
  have hdef : Definable1 M (fun R ↦ (millerPoset M).Le R T ∧ ∃ B ∈ U, Approx M D R B) :=
    (((millerPoset M).delta0_le 1 0).toDefinable.spec (trans millerP_mem ht)).and
      (DefinablePred.bex_const trans hu.mem
        ((definable_approx hd.mem).reindex (fun | 0 => 1 | _ => 0)))
  have hx : X ∈ M := sep_mem_of_definable hdef millerP_mem
  have hP : P ∈ X := ZFSet.mem_sep.mpr ⟨hp.mem_left, hp, hp'⟩
  have hden : ∀ R ∈ X, ∀ V, (millerPoset M).Le V R →
      ∃ W ∈ X, (millerPoset M).Le W V := by
    intro R hr V hv
    have hvt := hv.trans (ZFSet.mem_sep.mp hr).2.1
    obtain ⟨W, hw, hw'⟩ := h V hvt
    exact ⟨W, ZFSet.mem_sep.mpr ⟨hw.mem_left, hw.trans hvt, hw'⟩, hw⟩
  obtain ⟨C, b, hb, hF, hcx, e, he, hf, hc⟩ := choose_family hu hd hx hP
    ZFSet.sep_subset (fun _ hr ↦ (ZFSet.mem_sep.mp hr).2.2) hden
  obtain ⟨q, hq, hA⟩ := prune hu hd hb hF hcx he hf hc
  exact ⟨q, hq.trans hp, hA⟩

/-- Below any starting condition, one of the two tables decides densely
at every bit of some set belonging to the P-point. -/
theorem decisions (hu : IsPPointIn M U) (h : Decisions (millerPoset M) D E)
    (ht : T ∈ millerP M) :
    ∃ q, (millerPoset M).Le q T ∧ ∃ A ∈ U,
      (∀ i ∈ A, ∀ V, (millerPoset M).Le V q →
        ∃ W, (millerPoset M).Le W V ∧ ZFSet.pair W i ∈ D) ∨
      (∀ i ∈ A, ∀ V, (millerPoset M).Le V q →
        ∃ W, (millerPoset M).Le W V ∧ ZFSet.pair W i ∈ E) := by
  by_cases hd : ∀ R, (millerPoset M).Le R T → ∃ V, (millerPoset M).Le V R ∧
      ∃ B ∈ U, Approx M D V B
  · obtain ⟨q, hq, A, ha, hh⟩ := of_dense hu h.yes ht hd
    exact ⟨q, hq, A, ha, .inl hh⟩
  obtain ⟨R, hr⟩ := not_forall.mp hd
  obtain ⟨hrt, hn⟩ := not_imp.mp hr
  have he : ∀ V, (millerPoset M).Le V R → ∃ W, (millerPoset M).Le W V ∧
      ∃ B ∈ U, Approx M E W B := by
    intro V hv
    exact ⟨V, .refl hv.mem_left, (exists_approx hu h (mem_millerP.mp hv.mem_left)).resolve_left
      (fun ha ↦ hn ⟨V, hv, ha⟩)⟩
  obtain ⟨q, hq, A, ha, hh⟩ := of_dense hu h.no hrt.mem_left he
  exact ⟨q, hq.trans hrt, A, ha, .inr hh⟩

end MillerPPoint

/-- The ultrafilter generated by a ground-model P-point in a Miller
extension is a P-point. -/
theorem IsPPointIn.extend_miller {M : CTM.{u}} {U : ZFSet.{u}} {G : Set ZFSet.{u}}
    (hu : IsPPointIn M.carrier U) (hG : IsGeneric (millerPoset M.carrier) G) :
    IsPPointIn (M.extend _ hG).carrier (generatedPPoint (M.extend _ hG).carrier U) :=
  hu.extend millerPoset_isProper hG
    (PPointLimit.generates_of_decisions hu (fun _ _ h _ ht ↦ MillerPPoint.decisions hu h ht) hG)

end

end TopologyByExample.Forcing
