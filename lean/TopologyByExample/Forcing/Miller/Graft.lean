/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Logic.Equiv.Fin.Basic
public import TopologyByExample.Forcing.Laver.FiniteUnions
public import TopologyByExample.Forcing.Miller.Fusion
import Mathlib.Data.Set.Finite.Range
import TopologyByExample.Forcing.Cardinals.FiniteSubsets
import TopologyByExample.Forcing.MartinAxiom.Hechler
import TopologyByExample.Forcing.MartinAxiom.SouslinTrees
import TopologyByExample.Forcing.MartinAxiom.Towers
import TopologyByExample.Forcing.MartinAxiom.Unions

/-!
# Grafting Miller trees

At a fusion step a Miller tree is changed only above its grafting sites: the successors of the
protected splitting nodes which leave the bounded square. Replacing the parts above these sites by
smaller Miller trees gives a tree below the old one for the order `≤ₙ`. So a condition can be
refined such that only countably many members of an antichain stay compatible with it, and only
finitely many if they carry finitely many colours.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### Grafting sites at a Miller fusion step

Graft below an immediate successor of a protected split as soon as
that successor's graph leaves the bounded square. Such sites are
incomparable, since all splits strictly preceding a protected split
occur before a bounded prefix. -/

section

variable {T t u v w n k : ZFSet.{u}}

/-- A possible root for a graft below the protected splits at level n. -/
def MillerSite (n T v : ZFSet.{u}) : Prop :=
  v ∈ T ∧ ¬ MillerBounded n v ∧ ∃ u ∈ T,
    MillerProtected n T u ∧ ∃ k ∈ ZFSet.omega, v = snoc u k

theorem DefinablePred.millerSite (n T v : ℕ) : DefinablePred M (fun ρ ↦
    MillerSite (ρ n) (ρ T) (ρ v)) :=
  (mem nonempty v T).and ((PureDelta0.millerBounded n v).toDefinablePred.not.and
    (bex trans T ((millerProtected (n + 1) (T + 1) 0).and (bex_const trans omega_mem
      (PureDelta0.isSnoc 1 0 (v + 2)).toDefinablePred))))

theorem millerSite_mem (hn : n ∈ M) (hT : T ∈ M) : ZFSet.sep (MillerSite n T) T ∈ M := by
  refine sep_mem_of_definable ?_ hT
  exact ((DefinablePred.millerSite 0 1 2).spec hn).spec hT

omit [TransitiveModel M]

theorem MillerProtected.site (hu : MillerProtected n T u) (hk : k ∈ ZFSet.omega)
    (hm : snoc u k ∈ T) (hn : ¬ MillerBounded n (snoc u k)) : MillerSite n T (snoc u k) :=
  ⟨hm, hn, u, hu.mem, hu, k, hk, rfl⟩

theorem MillerProtected.sites (hu : MillerProtected n T u) (hn : n ∈ ZFSet.omega)
    {m : ZFSet.{u}} (hm : m ∈ ZFSet.omega) :
    ∃ k ∈ ZFSet.omega, m ∈ k ∧ MillerSite n T (snoc u k) := by
  obtain ⟨k, hk, hl, hchild⟩ := hu.split _ (union_mem_of_isOrdinal isOrdinal_omega hn hm)
  have hg := (isOrdinal_omega.mem hk).isTransitive _ hl
  have hnk : n ⊆ k := fun _ hx ↦ hg (ZFSet.mem_union.mpr (.inl hx))
  have hmk : m ∈ k := by
    rcases (isOrdinal_omega.mem hm).mem_trichotomous (isOrdinal_omega.mem hk) with h | h | h
    · exact h
    · subst m
      exact (ZFSet.mem_irrefl _ (ZFSet.mem_union.mpr (.inr hl) : n ∪ k ∈ n ∪ k)).elim
    exact (ZFSet.mem_irrefl _ (hg (ZFSet.mem_union.mpr (.inr h)))).elim
  exact ⟨k, hk, hmk, hu.site hk hchild fun hb ↦ ZFSet.mem_irrefl _ (hnk hb.snoc_index)⟩

theorem MillerSite.not_below (hv : MillerSite n T v) (hT : IsMillerTree M T)
    (hw : MillerProtected n T w) : ¬ v ⊆ w := by
  obtain ⟨hv, hb, u, hu, hp, k, hk, rfl⟩ := hv
  intro h
  have huw : u ⊆ w := fun _ hx ↦ h (subset_snoc _ _ hx)
  have hne : u ≠ w := by
    rintro rfl
    exact snoc_not_subset_self u k h
  obtain ⟨t, ht, hbt, hut, hne, htw⟩ := hw.earlier hT hu hp.split huw hne
  have hnt : ¬ t ⊆ u := fun htu ↦ hne (ZFSet.ext fun _ ↦ ⟨fun a ↦ hut a, fun a ↦ htu a⟩)
  exact hb (hbt.subset (snoc_subset_of_comparable (hT.2.1 hu) (hT.2.1 ht) hk hnt
    (finSeqs_prefix_linear (hT.2.1 hv) (hT.2.1 ht) (hT.2.1 hw.mem) h htw)))

theorem MillerSite.equal_of_subset (hv : MillerSite n T v) (hT : IsMillerTree M T)
    (hw : MillerSite n T w) (hs : v ⊆ w) : v = w := by
  obtain ⟨-, -, u, hu, hp, k, hk, rfl⟩ := hw
  exact ((subset_snoc_iff (hT.2.1 hv.1) (hT.2.1 hu) hk).mp hs).resolve_right
    (hv.not_below hT hp)

theorem MillerSite.protected_of_below (hv : MillerSite n T v) (hT : IsMillerTree M T)
    (ht : t ∈ T) (hsp : MillerSplit T t) (hs : t ⊆ v) (hne : t ≠ v) :
    MillerProtected n T t := by
  obtain ⟨-, -, u, hu, hp, k, hk, rfl⟩ := hv
  have htu := ((subset_snoc_iff (hT.2.1 ht) (hT.2.1 hu) hk).mp hs).resolve_left hne
  by_cases he : t = u
  · exact he.symm ▸ hp
  obtain ⟨_, -, hb, h, -, -⟩ := hp.earlier hT ht hsp htu he
  exact (hb.subset h).protected ht hsp

/-- Below any refinement there is a split outside the protected set. -/
theorem IsMillerTree.unprotected {R : ZFSet.{u}} (hT : IsMillerTree M T)
    (hR : IsMillerTree M R) (hs : R ⊆ T) (hn : n ∈ ZFSet.omega) :
    ∃ t ∈ R, MillerSplit T t ∧ ¬ MillerProtected n T t := by
  obtain ⟨u, hu, -, hsp, hh⟩ := hR.long_split hR.2.2.1 (ZFSet.omega_succ hn)
  obtain ⟨k, -, -, hk⟩ := hsp _ ZFSet.omega_zero
  obtain ⟨t, ht, hsub, hsp'⟩ := hR.exists_split hk
  refine ⟨t, ht, hsp'.mono hs, fun hp ↦ ?_⟩
  have hut : u ⊆ t := fun _ hx ↦ hsub (subset_snoc _ _ hx)
  have hne : u ≠ t := by
    rintro rfl
    exact snoc_not_subset_self _ _ hsub
  obtain ⟨_, -, hb, h, -, -⟩ := hp.earlier hT (hs hu) (hsp.mono hs) hut hne
  exact ZFSet.mem_irrefl n ((hb.subset h).dom_subset (hh (ZFSet.mem_insert _ _)))

end

/-! ### Grafting subtrees under protected Miller splits -/

section

/-- A set of grafting sites retaining all reservations and enough
additional children to preserve each split. -/
structure MillerSites (n T I : ZFSet.{u}) : Prop where
  site : ∀ v ∈ I, MillerSite n T v
  split : ∀ u, MillerProtected n T u → MillerSplit I u
  reserve : ∀ u, MillerProtected n T u → ∀ k ∈ ZFSet.omega, MillerReserved n T u k →
    ¬ MillerBounded n (snoc u k) → snoc u k ∈ I

/-- An internal family of Miller conditions indexed by the selected sites.
Each graft refines the corresponding cone. -/
structure MillerGraft (M : Set ZFSet.{u}) [TransitiveModel M] (n T I F : ZFSet.{u}) : Prop where
  tree : IsMillerTree M T
  sites : MillerSites n T I
  internal : F ∈ M
  func : ZFSet.IsFunc I (millerP M) F
  below : ∀ v ∈ I, (millerPoset M).Le (apply F v) (millerSubtree T v)

variable {n T I F t u v R : ZFSet.{u}}

theorem millerSites_all (T : ZFSet.{u}) (hn : n ∈ ZFSet.omega) :
    MillerSites n T (ZFSet.sep (MillerSite n T) T) where
  site := fun _ hv ↦ (ZFSet.mem_sep.mp hv).2
  split := fun _ hu _ hm ↦ by
    obtain ⟨k, hk, hmk, hs⟩ := hu.sites hn hm
    exact ⟨k, hk, hmk, ZFSet.mem_sep.mpr ⟨hs.1, hs⟩⟩
  reserve := fun _ hu _ hk hr hb ↦ ZFSet.mem_sep.mpr ⟨hr.child, hu.site hk hr.child hb⟩

namespace MillerGraft

theorem piece (h : MillerGraft M n T I F) (hv : v ∈ I) : IsMillerTree M (apply F v) :=
  (millerPoset_le_iff.mp (h.below v hv)).1

theorem piece_subset (h : MillerGraft M n T I F) (hv : v ∈ I) :
    apply F v ⊆ millerSubtree T v :=
  (millerPoset_le_iff.mp (h.below v hv)).2.2

theorem piece_mem (h : MillerGraft M n T I F) (hv : v ∈ I) : v ∈ apply F v := by
  obtain ⟨t, ht, -, hsp⟩ := (h.piece hv).exists_split (h.piece hv).2.2.1
  have hm := (h.sites.site v hv).1
  have hc := h.tree.subtree hm
  have hv' : v ∈ millerSubtree T v := ZFSet.mem_sep.mpr ⟨hm, .inl fun _ hx ↦ hx⟩
  have hs := (hsp.mono (h.piece_subset hv)).above_trunk hc.2.1 (h.piece_subset hv ht) hv'
    (fun _ hx ↦ (ZFSet.mem_sep.mp hx).2)
  exact (h.piece hv).prefix_mem ht (h.tree.2.1 hm) hs

theorem mem_iff (h : MillerGraft M n T I F) :
    t ∈ ZFSet.sUnion (ran F) ↔ ∃ v ∈ I, t ∈ apply F v := by
  rw [ZFSet.mem_sUnion]
  constructor
  · rintro ⟨S, hs, ht⟩
    obtain ⟨v, hv⟩ := mem_ran.mp hs
    exact ⟨v, (ZFSet.pair_mem_prod.mp (h.func.1 hv)).1,
      (apply_eq_of_mem (isFunction_of_isFunc h.func) hv).symm ▸ ht⟩
  · rintro ⟨v, hv, ht⟩
    exact ⟨_, mem_ran.mpr ⟨v, pair_apply_mem (isFunction_of_isFunc h.func)
      ((dom_eq_of_isFunc h.func).symm ▸ hv)⟩, ht⟩

theorem sites_subset (h : MillerGraft M n T I F) : I ⊆ ZFSet.sUnion (ran F) :=
  fun _ hv ↦ h.mem_iff.mpr ⟨_, hv, h.piece_mem hv⟩

theorem subset (h : MillerGraft M n T I F) : ZFSet.sUnion (ran F) ⊆ T := by
  intro t ht
  obtain ⟨v, hv, hm⟩ := h.mem_iff.mp ht
  exact (ZFSet.mem_sep.mp (h.piece_subset hv hm)).1

theorem split (h : MillerGraft M n T I F) (hu : MillerProtected n T u) :
    MillerSplit (ZFSet.sUnion (ran F)) u :=
  (h.sites.split u hu).mono h.sites_subset

theorem above (h : MillerGraft M n T I F) (hv : v ∈ I) (ht : t ∈ ZFSet.sUnion (ran F))
    (hs : v ⊆ t) : t ∈ apply F v := by
  obtain ⟨w, hw, hm⟩ := h.mem_iff.mp ht
  have hv' := h.sites.site v hv
  have hw' := h.sites.site w hw
  have he : v = w := by
    rcases (ZFSet.mem_sep.mp (h.piece_subset hw hm)).2 with htw | hwt
    · exact hv'.equal_of_subset h.tree hw' (fun _ hx ↦ htw (hs hx))
    have hc := finSeqs_prefix_linear (h.tree.2.1 hv'.1) (h.tree.2.1 hw'.1)
      (h.tree.2.1 (h.subset ht)) hs hwt
    exact hc.elim (hv'.equal_of_subset h.tree hw') fun hwv ↦
      (hw'.equal_of_subset h.tree hv' hwv).symm
  exact he.symm ▸ hm

theorem union_tree (h : MillerGraft M n T I F) : IsMillerTree M (ZFSet.sUnion (ran F)) := by
  refine ⟨sUnion_mem (ran_mem h.internal), fun _ hx ↦ h.tree.2.1 (h.subset hx), ?_, ?_, ?_, ?_⟩
  · obtain ⟨u, hu⟩ := h.tree.firstSplit h.tree.2.2.1
    have hp : MillerProtected n T u :=
      ⟨∅, h.tree.2.2.1, fun x hx ↦ (ZFSet.notMem_empty x hx).elim, hu⟩
    obtain ⟨_, -, -, hv⟩ := h.sites.split u hp _ ZFSet.omega_zero
    exact h.mem_iff.mpr ⟨_, hv, (h.piece hv).2.2.1⟩
  · intro x hx y hy hyx
    obtain ⟨v, hv, hm⟩ := h.mem_iff.mp hx
    exact h.mem_iff.mpr ⟨v, hv, (h.piece hv).prefix_mem hm hy hyx⟩
  · intro x hx
    obtain ⟨v, hv, hm⟩ := h.mem_iff.mp hx
    obtain ⟨y, hy, hxy, hsp⟩ := (h.piece hv).exists_split hm
    exact ⟨y, h.mem_iff.mpr ⟨v, hv, hy⟩, hxy,
      hsp.mono fun _ hz ↦ h.mem_iff.mpr ⟨v, hv, hz⟩⟩
  intro x hx i hi j hj hne hxi hxj
  obtain ⟨v, hv, hm⟩ := h.mem_iff.mp hx
  by_cases hs : v ⊆ x
  · have hc := (h.piece hv).split_of_two hm hi hj hne
      (h.above hv hxi (fun _ hz ↦ subset_snoc _ _ (hs hz)))
      (h.above hv hxj (fun _ hz ↦ subset_snoc _ _ (hs hz)))
    exact hc.mono fun _ hz ↦ h.mem_iff.mpr ⟨v, hv, hz⟩
  have hsp := h.tree.split_of_two (h.subset hx) hi hj hne (h.subset hxi) (h.subset hxj)
  exact h.split ((h.sites.site v hv).protected_of_below h.tree (h.subset hx) hsp
    ((ZFSet.mem_sep.mp (h.piece_subset hv hm)).2.resolve_right hs)
    (fun he ↦ hs (he ▸ fun _ hz ↦ hz)))

/-- The selected grafts preserve the fusion order. -/
theorem leAt (h : MillerGraft M n T I F) : MillerLeAt M n (ZFSet.sUnion (ran F)) T := by
  refine ⟨millerPoset_le_iff.mpr ⟨h.union_tree, h.tree, h.subset⟩,
    fun u _ hu ↦ ⟨h.split hu, fun k hk hr ↦ ?_⟩⟩
  by_cases hb : MillerBounded n (snoc u k)
  · obtain ⟨v, hv⟩ := h.tree.firstSplit hr.child
    have hp : MillerProtected n T v := ⟨_, hr.child, hb, hv⟩
    exact h.union_tree.prefix_mem ((h.split hp).mem h.union_tree (h.tree.2.1 hp.mem))
      (h.tree.2.1 hr.child) hv.1
  exact h.sites_subset (h.sites.reserve u hu k hk hr hb)

/-- Every stronger tree meets a graft. -/
theorem predense (h : MillerGraft M n T I F) (hn : n ∈ ZFSet.omega)
    (hr : (millerPoset M).Le R (ZFSet.sUnion (ran F))) :
    ∃ v ∈ I, (millerPoset M).Compat R (apply F v) := by
  obtain ⟨hR, -, hs⟩ := millerPoset_le_iff.mp hr
  obtain ⟨t, ht, hsp, hnp⟩ := h.tree.unprotected hR (fun _ hx ↦ h.subset (hs hx)) hn
  obtain ⟨v, hv, hm⟩ := h.mem_iff.mp (hs ht)
  have hvt : v ⊆ t := by
    rcases (ZFSet.mem_sep.mp (h.piece_subset hv hm)).2 with htv | hvt
    · by_cases he : t = v
      · exact he ▸ fun _ hz ↦ hz
      exact (hnp ((h.sites.site v hv).protected_of_below h.tree (h.subset (hs ht))
        hsp htv he)).elim
    exact hvt
  have hvr := hR.prefix_mem ht (h.tree.2.1 (h.sites.site v hv).1) hvt
  refine ⟨v, hv, _, mem_millerP.mpr (hR.subtree hvr), millerSubtree_le hR hvr,
    millerPoset_le_iff.mpr ⟨hR.subtree hvr, h.piece hv, ?_⟩⟩
  intro x hx
  obtain ⟨hx, hxv | hvx⟩ := ZFSet.mem_sep.mp hx
  · exact (h.piece hv).prefix_mem (h.piece_mem hv) (hR.2.1 hx) hxv
  exact h.above hv (hs hx) hvx

end MillerGraft

end

/-! ### Choosing grafts to meet a Miller antichain -/

section

variable {n T I F A B v : ZFSet.{u}}

/-- A family of attainable refinements at the selected sites can be
chosen inside the model. -/
theorem MillerSites.select (h : MillerSites n T I) (hT : IsMillerTree M T)
    (hi : I ∈ M) {Q : ZFSet.{u} → Prop} (hd : Definable1 M Q)
    (he : ∀ v ∈ I, ∃ V, (millerPoset M).Le V (millerSubtree T v) ∧ Q V) :
    ∃ F, MillerGraft M n T I F ∧ ∀ v ∈ I, Q (apply F v) := by
  let R (v V : ZFSet.{u}) := V ⊆ T ∧ (∀ x ∈ V, x ⊆ v ∨ v ⊆ x) ∧ Q V
  have hr : Definable2 M R :=
    ((PureDelta0.subset 2 0).toDefinablePred.spec hT.1).and
      ((PureDelta0.ball 1 ((PureDelta0.subset 0 1).or
        (PureDelta0.subset 1 0))).toDefinablePred.and (hd.reindex (fun _ ↦ 1)))
  have hw : ∀ v ∈ I, ∃ V ∈ millerP M, R v V := by
    intro v hv
    obtain ⟨V, hl, hq⟩ := he v hv
    have hs := (millerPoset_le_iff.mp hl).2.2
    exact ⟨V, hl.mem_left, fun _ hx ↦ (ZFSet.mem_sep.mp (hs hx)).1,
      fun _ hx ↦ (ZFSet.mem_sep.mp (hs hx)).2, hq⟩
  obtain ⟨F, hf, hfunc, hv⟩ := exists_selector_of_definable hi millerP_mem hr hw
  refine ⟨F, ⟨hT, h, hf, hfunc, fun v hm ↦ ?_⟩, fun v hm ↦ (hv v hm).2.2⟩
  exact millerPoset_le_iff.mpr ⟨mem_millerP.mp (apply_mem_codomain hfunc hm),
    hT.subtree (h.site v hm).1,
    fun x hx ↦ ZFSet.mem_sep.mpr ⟨(hv v hm).1 hx, (hv v hm).2.1 x hx⟩⟩

/-- A compatible antichain member at a site is accepted if it is in B.
A refinement into it rules out every other member. -/
def MillerAccept (M : Set ZFSet.{u}) [TransitiveModel M] (A B V : ZFSet.{u}) : Prop :=
  ∀ a ∈ A, (millerPoset M).Compat V a → (millerPoset M).Le V a ∧ a ∈ B

theorem definable_millerAccept (hA : A ∈ M) (hB : B ∈ M) :
    Definable1 M (MillerAccept M A B) :=
  DefinablePred.ball_const trans hA (((millerPoset M).delta0_compat 1 0).toDefinable.imp
    (((millerPoset M).delta0_le 1 0).toDefinable.and (DefinablePred.mem_const hB 0)))

theorem MillerSites.accept (h : MillerSites n T I) (hT : IsMillerTree M T) (hi : I ∈ M)
    (hA : A ∈ M) (ha : (millerPoset M).IsAntichain A)
    (hB : B ∈ M) (hs : B ⊆ A)
    (hw : ∀ v ∈ I, (∃ a ∈ A, (millerPoset M).Compat (millerSubtree T v) a) →
      ∃ b ∈ B, (millerPoset M).Compat (millerSubtree T v) b) :
    ∃ F, MillerGraft M n T I F ∧ ∀ v ∈ I, MillerAccept M A B (apply F v) := by
  apply h.select hT hi (definable_millerAccept hA hB)
  intro v hv
  by_cases he : ∃ a ∈ A, (millerPoset M).Compat (millerSubtree T v) a
  · obtain ⟨b, hb, V, hm, hl, hlb⟩ := hw v hv he
    refine ⟨V, hl, fun a h' hc ↦ ?_⟩
    have he : a = b := by
      obtain ⟨W, hw', hWV, hWa⟩ := hc
      exact Classical.byContradiction fun hne ↦ ha.2 a h' b (hs hb) hne
        ⟨W, hw', hWa, hWV.trans hlb⟩
    exact he.symm ▸ ⟨hlb, hb⟩
  exact ⟨_, .refl (mem_millerP.mpr (hT.subtree (h.site v hv).1)),
    fun a ha' hc ↦ (he ⟨a, ha', hc⟩).elim⟩

theorem MillerGraft.compat_piece (h : MillerGraft M n T I F) (hn : n ∈ ZFSet.omega)
    {a : ZFSet.{u}} (hc : (millerPoset M).Compat (ZFSet.sUnion (ran F)) a) :
    ∃ v ∈ I, (millerPoset M).Compat (apply F v) a := by
  obtain ⟨R, -, hr, hra⟩ := hc
  obtain ⟨v, hv, W, hw, hwr, hwv⟩ := h.predense hn hr
  exact ⟨v, hv, W, hw, hwv, hwr.trans hra⟩

end

/-! ### Countable compatibility for Miller forcing

Assign each compatible member of an antichain to a graft below it.
Two members assigned to the same graft are compatible and hence equal. -/

section

variable {n T I F A B : ZFSet.{u}}

theorem miller_compat_mem (hT : T ∈ M) (hA : A ∈ M) :
    ZFSet.sep (fun a ↦ (millerPoset M).Compat T a) A ∈ M := by
  refine sep_mem_of_definable ?_ hA
  exact ((millerPoset M).delta0_compat 0 1).toDefinable.spec hT

theorem MillerGraft.countable (h : MillerGraft M n T I F) (hn : n ∈ ZFSet.omega)
    (hi : I ∈ M) (hA : A ∈ M) (ha : (millerPoset M).IsAntichain A)
    (hp : ∀ v ∈ I, MillerAccept M A B (apply F v)) :
    IsCountableIn M (ZFSet.sep (fun a ↦ (millerPoset M).Compat (ZFSet.sUnion (ran F)) a) A) := by
  let C := ZFSet.sep (fun a ↦ (millerPoset M).Compat (ZFSet.sUnion (ran F)) a) A
  have hc : C ∈ M := miller_compat_mem h.union_tree.1 hA
  have hci : IsCountableIn M I := isCountableIn_of_subset hi (finSeqs_mem_of_mem omega_mem)
    (fun _ hv ↦ h.tree.2.1 (h.sites.site _ hv).1) isCountableIn_finSeqs_omega
  let D (a v) := ∃ V ∈ millerP M, ZFSet.pair v V ∈ F ∧ (millerPoset M).Le V a
  have hd : Definable2 M D := DefinablePred.bex_const trans millerP_mem
    (((Delta0Pred.pair_mem_const trans nonempty h.internal 2 0).and
      ((millerPoset M).delta0_le 0 1)).toDefinable)
  have he : ∀ a ∈ C, ∃ v ∈ I, D a v := by
    intro a ha'
    obtain ⟨ha', hca⟩ := ZFSet.mem_sep.mp ha'
    obtain ⟨v, hv, hcv⟩ := h.compat_piece hn hca
    exact ⟨v, hv, _, apply_mem_codomain h.func hv, pair_apply_mem (isFunction_of_isFunc h.func)
      ((dom_eq_of_isFunc h.func).symm ▸ hv), (hp v hv a ha' hcv).1⟩
  obtain ⟨g, hg, hgf, hsel⟩ := exists_selector_of_definable hc hi hd he
  refine isCountableIn_of_hasInjectionIn hc hi ⟨g, hg, hgf, ?_⟩ hci
  intro a ha' b hb' v _ hva hvb
  have hg' := isFunction_of_isFunc hgf
  have heq := (apply_eq_of_mem hg' hva).trans (apply_eq_of_mem hg' hvb).symm
  obtain ⟨U, hu, hU, hUa⟩ := hsel a ha'
  obtain ⟨V, _, hV, hVb⟩ := hsel b hb'
  rw [heq] at hU
  obtain rfl := (isFunction_of_isFunc h.func).2 _ U V hU hV
  exact Classical.byContradiction fun hne ↦ ha.2 a (ZFSet.mem_sep.mp ha').1 b
    (ZFSet.mem_sep.mp hb').1 hne ⟨_, hu, hUa, hVb⟩

/-- If the sites can be refined into the desired part B of an antichain
whenever they meet the antichain, the grafted tree sees only a countable
subset of B. -/
theorem MillerSites.thin (h : MillerSites n T I) (hT : IsMillerTree M T)
    (hn : n ∈ ZFSet.omega) (hi : I ∈ M)
    (hA : A ∈ M) (ha : (millerPoset M).IsAntichain A)
    (hB : B ∈ M) (hs : B ⊆ A)
    (hw : ∀ v ∈ I, (∃ a ∈ A, (millerPoset M).Compat (millerSubtree T v) a) →
      ∃ b ∈ B, (millerPoset M).Compat (millerSubtree T v) b) :
    ∃ S, MillerLeAt M n S T ∧
      IsCountableIn M (ZFSet.sep (fun a ↦ (millerPoset M).Compat S a) A) ∧
      ∀ a ∈ A, (millerPoset M).Compat S a → a ∈ B := by
  obtain ⟨F, hg, hp⟩ := h.accept hT hi hA ha hB hs hw
  refine ⟨_, hg.leAt, hg.countable hn hi hA ha hp, fun a hm hc ↦ ?_⟩
  obtain ⟨v, hv, hcv⟩ := hg.compat_piece hn hc
  exact (hp v hv a hm hcv).2

/-- Miller forcing satisfies the countable compatibility clause of Axiom A. -/
theorem miller_axiomA_compat (hT : IsMillerTree M T) (hn : n ∈ ZFSet.omega)
    (hA : A ∈ M) (ha : (millerPoset M).IsAntichain A) :
    ∃ S ∈ millerP M, MillerLeAt M n S T ∧
      IsCountableIn M (ZFSet.sep (fun a ↦ (millerPoset M).Compat S a) A) := by
  have hi := millerSite_mem (trans omega_mem hn) hT.1
  obtain ⟨S, hl, hc, -⟩ := (millerSites_all T hn).thin hT hn hi hA ha hA
    (fun _ hx ↦ hx) (fun _ _ h ↦ h)
  exact ⟨S, hl.le.mem_left, hl, hc⟩

end

/-! ### Counting protected splits in a Miller tree

A graph inside n × n has at most n entries, each less than n.
Allowing an extra symbol for a missing entry gives (n+1)^n possible
prefixes. Each protects one split with at most n reserved children. -/

/-- One colour for the split and one per threshold, for each possible prefix. -/
def millerWidth (n : ℕ) : ℕ := (n + 1) ^ (n + 1)

private theorem millerPrefixes (n d : ℕ) :
    ∃ g : Fin ((n + 1) ^ d) → ZFSet.{u}, ∀ t ∈ finSeqs ZFSet.omega,
      MillerBounded (zfNat n) t → dom t ⊆ zfNat d → ∃ i, g i = t := by
  induction d with
  | zero =>
    refine ⟨fun _ ↦ ∅, fun t ht _ hd ↦ ⟨0, ZFSet.ext fun x ↦ ?_⟩⟩
    refine ⟨fun h ↦ (ZFSet.notMem_empty _ h).elim, fun h ↦ ?_⟩
    obtain ⟨i, k, rfl⟩ := (finSeqs_isFunction ht).1 x h
    exact (ZFSet.notMem_empty _ (hd (mem_dom.mpr ⟨k, h⟩))).elim
  | succ d ih =>
    obtain ⟨g, hg⟩ := ih
    let h (i : Fin ((n + 1) ^ d)) : Fin (n + 1) → ZFSet.{u} :=
      Fin.cases (g i) fun j ↦ snoc (g i) (zfNat j.val)
    rw [pow_succ]
    let e : Fin ((n + 1) ^ d) × Fin (n + 1) ≃ Fin ((n + 1) ^ d * (n + 1)) := finProdFinEquiv
    refine ⟨fun i ↦ h (e.symm i).1 (e.symm i).2, fun t ht hb hd ↦ ?_⟩
    obtain ⟨a, ha⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega ht)
    rw [ha, zfNat_subset_iff] at hd
    rcases Nat.eq_or_lt_of_le hd with he | hl
    · rw [he] at ha
      have hm : zfNat d ∈ dom t := ha.symm ▸ ZFSet.mem_insert _ _
      have hs := (isOrdinal_omega.mem (finSeqs_dom_mem_omega ht)).isTransitive _ hm
      have hx := restrict_mem_finSeqs ht hs (zfNat_mem_omega d)
      obtain ⟨i, hi⟩ := hg _ hx (hb.subset (fun _ h ↦ (mem_restrict.mp h).1))
        (by rw [dom_restrict_of_subset hs])
      have ht' : snoc (g i) (apply t (zfNat d)) = t := by
        rw [hi, ← restrict_succ_eq_snoc ht hm,
          ← show dom t = insert (zfNat d) (zfNat d) from ha, finSeqs_restrict_self ht]
      have hk : apply t (zfNat d) ∈ zfNat n :=
        MillerBounded.snoc_index (ht'.symm ▸ hb : MillerBounded _ (snoc (g i) _))
      obtain ⟨j, hj⟩ := mem_omega_iff.mp (finSeqs_apply_mem_omega ht hm)
      rw [hj] at hk ht'
      refine ⟨e (i, Fin.succ (⟨j, zfNat_mem_iff.mp hk⟩ : Fin n)), ?_⟩
      simp only [e.symm_apply_apply]
      exact ht'
    obtain ⟨i, hi⟩ := hg t ht hb (by rw [ha, zfNat_subset_iff]; exact Nat.le_of_lt_succ hl)
    exact ⟨e (i, 0), by simp only [e.symm_apply_apply]; exact hi⟩

/-- A finite list of bounded size covering exactly the protected splits. -/
theorem miller_protected_nodes {T : ZFSet.{u}} (hT : IsMillerTree M T) (n : ℕ) :
    ∃ f : Fin ((n + 1) ^ n) → ZFSet.{u}, ∀ u,
      (∃ i, f i = u) ↔ MillerProtected (zfNat n) T u := by
  obtain ⟨g, hg⟩ := millerPrefixes.{u} n n
  have hp (i) : ∃ u, MillerProtected (zfNat n) T u ∧
      (g i ∈ T → MillerBounded (zfNat n) (g i) → MillerFirstSplit T (g i) u) := by
    by_cases h : g i ∈ T ∧ MillerBounded (zfNat n) (g i)
    · obtain ⟨u, hu⟩ := hT.firstSplit h.1
      exact ⟨u, ⟨_, h.1, h.2, hu⟩, fun _ _ ↦ hu⟩
    obtain ⟨u, hu⟩ := hT.firstSplit hT.2.2.1
    exact ⟨u, ⟨_, hT.2.2.1, fun x hx ↦ (ZFSet.notMem_empty x hx).elim, hu⟩,
      fun h1 h2 ↦ (h ⟨h1, h2⟩).elim⟩
  choose f hf hf' using hp
  refine ⟨f, fun u ↦ ⟨fun ⟨i, hi⟩ ↦ hi ▸ hf i, ?_⟩⟩
  rintro ⟨t, ht, hb, hu⟩
  obtain ⟨i, rfl⟩ := hg _ (hT.2.1 ht) hb hb.dom_subset
  exact ⟨i, (hf' i ht hb).unique hT hu⟩

/-! ### A finite list of colours at a Miller fusion step

At each protected split, keep one colour occurring on unboundedly
many grafting sites and one attainable colour for each reservation. -/

section

variable {ι : Type*} [Finite ι]

private theorem unbounded_colour {P : ι → ZFSet.{u} → Prop}
    (hd : ∀ m ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, m ∈ k ∧ ∃ i, P i k) :
    ∃ i, ∀ m ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, m ∈ k ∧ P i k := by
  by_contra! h
  have aux (A : Set ι) (ha : A.Finite) :
      ∃ m ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, m ∈ k → ∀ i ∈ A, ¬ P i k := by
    induction A, ha using Set.Finite.induction_on with
    | empty => exact ⟨_, ZFSet.omega_zero, fun _ _ _ i hi ↦ (Set.notMem_empty i hi).elim⟩
    | @insert i A _ _ ih =>
      obtain ⟨b, hb, hbound⟩ := ih
      obtain ⟨c, hc, hnew⟩ := h i
      refine ⟨b ∪ c, union_mem_of_isOrdinal isOrdinal_omega hb hc, fun k hk hbc j hj ↦ ?_⟩
      obtain ⟨hb', hc'⟩ := mem_of_union_mem_omega hb hc hk hbc
      rcases hj with rfl | hj
      · exact hnew k hk hc'
      exact hbound k hk hb' j hj
  obtain ⟨m, hm, h'⟩ := aux Set.univ Set.finite_univ
  obtain ⟨k, hk, hl, i, hi⟩ := hd m hm
  exact h' k hk hl i trivial hi

private theorem split_colours {T t : ZFSet.{u}} {n : ℕ} (C : ι → ZFSet.{u} → Prop)
    (hc : ∀ v ∈ T, ∃ i, C i v) (ht : MillerProtected (zfNat n) T t) :
    ∃ g : Fin (n + 1) → ι,
      (∀ m ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, m ∈ k ∧
        MillerSite (zfNat n) T (snoc t k) ∧ ∃ i, C (g i) (snoc t k)) ∧
      ∀ k ∈ ZFSet.omega, MillerReserved (zfNat n) T t k → ∃ i, C (g i) (snoc t k) := by
  let P (i k) := MillerSite (zfNat n) T (snoc t k) ∧ C i (snoc t k)
  have h : ∀ m ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, m ∈ k ∧ ∃ i, P i k := by
    intro m hm
    obtain ⟨k, hk, hl, hs⟩ := ht.sites (zfNat_mem_omega n) hm
    obtain ⟨i, hi⟩ := hc _ hs.1
    exact ⟨k, hk, hl, i, hs, hi⟩
  obtain ⟨i, hi⟩ := unbounded_colour h
  have he (j : Fin n) : ∃ c, ∀ k ∈ ZFSet.omega, MillerNext T t (zfNat j.val) k →
      C c (snoc t k) := by
    obtain ⟨k, hk, hnext⟩ := ht.split.next (zfNat_mem_omega j.val)
    obtain ⟨c, hc⟩ := hc _ hnext.2.1
    exact ⟨c, fun _ hl hn ↦ (hnext.unique hn hk hl) ▸ hc⟩
  choose f hf using he
  refine ⟨Fin.cases i f, ?_, ?_⟩
  · intro m hm
    obtain ⟨k, hk, hl, hs, h'⟩ := hi m hm
    exact ⟨k, hk, hl, hs, 0, h'⟩
  rintro k hk ⟨m, hm, hr⟩
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hm)
  let a : Fin n := ⟨j, zfNat_mem_iff.mp hm⟩
  exact ⟨a.succ, hf a k hk hr⟩

/-- A list of at most `millerWidth n` colours suffices to retain all
the required grafting sites. -/
theorem miller_choose_colours {T : ZFSet.{u}} (hT : IsMillerTree M T)
    (n : ℕ) (C : ι → ZFSet.{u} → Prop) (hc : ∀ v ∈ T, ∃ i, C i v) :
    ∃ f : Fin (millerWidth n) → ι,
      MillerSites (zfNat n) T (ZFSet.sep
        (fun v ↦ MillerSite (zfNat n) T v ∧ ∃ i, C (f i) v) T) := by
  obtain ⟨g, hg⟩ := miller_protected_nodes hT n
  choose c h1 h2 using fun i ↦ split_colours C hc ((hg _).mp ⟨i, rfl⟩)
  rw [millerWidth, pow_succ]
  let e : Fin ((n + 1) ^ n) × Fin (n + 1) ≃ Fin ((n + 1) ^ n * (n + 1)) := finProdFinEquiv
  let f (i) := c (e.symm i).1 (e.symm i).2
  have hf (i j) : f (e (i, j)) = c i j := by simp only [f, e.symm_apply_apply]
  refine ⟨f, fun _ hv ↦ (ZFSet.mem_sep.mp hv).2.1, ?_, ?_⟩
  · intro u hu m hm
    obtain ⟨i, rfl⟩ := (hg _).mpr hu
    obtain ⟨k, hk, hl, hs, j, hc⟩ := h1 i m hm
    exact ⟨k, hk, hl, ZFSet.mem_sep.mpr ⟨hs.1, hs, e (i, j), by rw [hf]; exact hc⟩⟩
  intro u hu k hk hr hb
  obtain ⟨i, rfl⟩ := (hg _).mpr hu
  obtain ⟨j, hc⟩ := h2 i k hk hr
  exact ZFSet.mem_sep.mpr ⟨hr.child, hu.site hk hr.child hb, e (i, j), by rw [hf]; exact hc⟩

end

/-! ### Finite-colour thinning of Miller antichains -/

section

variable {T A B : ZFSet.{u}}

theorem PureDelta0.millerSubtree (T v S : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ρ S = TopologyByExample.Forcing.millerSubtree (ρ T) (ρ v)) := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ S ⊆ ρ T ∧
      ∀ x ∈ ρ T, x ∈ ρ S ↔ x ⊆ ρ v ∨ ρ v ⊆ x) :=
    (subset S T).and (ball T ((mem 0 (S + 1)).iff ((subset 0 (v + 1)).or (subset (v + 1) 0))))
  refine h.of_iff fun ρ ↦ ⟨fun ⟨hs, he⟩ ↦ ZFSet.ext fun x ↦ ?_, fun h' ↦ ?_⟩
  · exact ⟨fun hx ↦ ZFSet.mem_sep.mpr ⟨hs hx, (he x (hs hx)).mp hx⟩, fun hx ↦
      (he x (ZFSet.mem_sep.mp hx).1).mpr (ZFSet.mem_sep.mp hx).2⟩
  · rw [h']
    exact ⟨ZFSet.sep_subset, fun _ hx ↦ ⟨fun h ↦ (ZFSet.mem_sep.mp h).2,
      fun h ↦ ZFSet.mem_sep.mpr ⟨hx, h⟩⟩⟩

theorem definable_millerConeCompat (hT : T ∈ M) (hB : B ∈ M) :
    Definable1 M (fun v ↦ ∃ a ∈ B, (millerPoset M).Compat (millerSubtree T v) a) := by
  refine (DefinablePred.ex (((PureDelta0.millerSubtree 0 2 1).toDefinablePred.spec hT).and
    (DefinablePred.bex_const trans hB ((millerPoset M).delta0_compat 1 0).toDefinable))).of_iff
      fun ρ hρ ↦ ?_
  simp only [envCons_zero, envCons_succ]
  exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, laverSubtree_mem hT (hρ 0), rfl, h⟩⟩

/-- Preserve the indicated Miller fusion level while reducing a predense
antichain to countably many compatible members of at most
`millerWidth n` colours. -/
theorem miller_narrow_antichain (hT : IsMillerTree M T) (n : ℕ)
    (hA : A ∈ M) (ha : (millerPoset M).IsAntichain A)
    (hd : IsPredenseBelow (millerPoset M) A T)
    {ι : Type*} [Finite ι] (D : ι → ZFSet.{u}) (hD : ∀ i, D i ∈ M)
    (hs : ∀ i, D i ⊆ A) (hcov : ∀ a ∈ A, ∃ i, a ∈ D i) :
    ∃ S, MillerLeAt M (zfNat n) S T ∧
      ∃ C ∈ M, IsCountableIn M C ∧ ∃ f : Fin (millerWidth n) → ι,
        ∀ a ∈ A, (millerPoset M).Compat S a → a ∈ C ∧ ∃ j, a ∈ D (f j) := by
  let P := millerPoset M
  let Q (i v) := ∃ a ∈ D i, P.Compat (millerSubtree T v) a
  have hq : ∀ v ∈ T, ∃ i, Q i v := by
    intro v hv
    obtain ⟨a, hm, hc⟩ := hd _ (millerSubtree_le hT hv)
    obtain ⟨i, hi⟩ := hcov a hm
    exact ⟨i, a, hi, hc⟩
  obtain ⟨f, hf⟩ := miller_choose_colours hT n Q hq
  let B := ZFSet.sUnion (ZFSet.range (D ∘ f))
  have hb : B ∈ M := sUnion_mem (finite_range_mem fun i ↦ hD (f i))
  have hm (a) : a ∈ B ↔ ∃ i, a ∈ D (f i) := by
    simp only [B, ZFSet.mem_sUnion, ZFSet.mem_range, Function.comp_apply]
    exact ⟨fun ⟨_, ⟨i, he⟩, h⟩ ↦ ⟨i, he.symm ▸ h⟩, fun ⟨i, h⟩ ↦ ⟨_, ⟨i, rfl⟩, h⟩⟩
  have hsub : B ⊆ A := by
    intro a ha'
    obtain ⟨i, hi⟩ := (hm a).mp ha'
    exact hs _ hi
  let I := ZFSet.sep (fun v ↦ MillerSite (zfNat n) T v ∧ ∃ i, Q (f i) v) T
  have hi : I ∈ M := by
    refine sep_mem_of_definable ?_ hT.1
    have hn : zfNat n ∈ M := trans omega_mem (zfNat_mem_omega n)
    refine (((DefinablePred.millerSite 0 1 2).spec hn).spec hT.1).and
      ((definable_millerConeCompat hT.1 hb).of_iff fun ρ _ ↦ ?_)
    exact ⟨fun ⟨a, ha', hc⟩ ↦
      let ⟨i, hi⟩ := (hm a).mp ha'
      ⟨i, a, hi, hc⟩, fun ⟨i, a, hi, hc⟩ ↦ ⟨a, (hm a).mpr ⟨i, hi⟩, hc⟩⟩
  have hw : ∀ v ∈ I, ∃ b ∈ B, P.Compat (millerSubtree T v) b := by
    intro v hv
    obtain ⟨_, _, i, b, hi, hc⟩ := ZFSet.mem_sep.mp hv
    exact ⟨b, (hm b).mpr ⟨i, hi⟩, hc⟩
  obtain ⟨S, hl, hc, hsmall⟩ := hf.thin hT (zfNat_mem_omega n) hi hA ha hb hsub
    (fun v hv _ ↦ hw v hv)
  exact ⟨S, hl, _, miller_compat_mem hl.tree.1 hA, hc, f, fun a hm' hca ↦
    ⟨ZFSet.mem_sep.mpr ⟨hm', hca⟩, (hm a).mp (hsmall a hm' hca)⟩⟩

end

end TopologyByExample.Forcing
