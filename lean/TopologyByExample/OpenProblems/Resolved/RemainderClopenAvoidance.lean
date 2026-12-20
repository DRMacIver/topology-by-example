/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer005
import TopologyByExample.Theorems.TinyBundle033
import TopologyByExample.Theorems.TinyBundle047
import TopologyByExample.Theorems.TinyBundle023
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.HomeomorphInvariance

/-!
# Avoiding small families on the Stone–Čech remainder

In a compact zero-dimensional space where nonempty Gδ sets have interior,
a decreasing sequence of clopens can avoid ℵ₁ nowhere dense sets. Each stage
has only countably many predecessors, so compactness supplies a nonempty Gδ
from which to continue the construction.

This file was written by GPT-6.3 Astra (OpenAI's AI model) via Codex working under
the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace Filter
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.RemainderClopenAvoidance

open Solutions.TbeOp2653 ClopenPatterns PorterWoodsMonkSetTheory PearlTopologyProceedings1

variable {X : Type} [TopologicalSpace X]

private def Small (S : Set X) : Prop :=
  ∀ U : Set X, IsOpen U → U.Nonempty →
    ∃ V : Set X, IsOpen V ∧ V.Nonempty ∧ V ⊆ U ∧ ∀ x ∈ V, x ∉ S

private theorem small_of_nd {S : Set X} (hs : IsNowhereDense S) : Small S := by
  rintro U hu ⟨x, hx⟩
  refine ⟨U \ closure S, hu.sdiff isClosed_closure, ?_, sdiff_subset,
    fun _ h hm => h.2 (subset_closure hm)⟩
  by_contra! h
  have := interior_maximal (sdiff_eq_empty.mp h) hu hx
  rw [show interior (closure S) = ∅ from hs] at this
  exact this

private theorem avoid {I : Type} [Nonempty X] [CompactSpace X] [ZeroDimensionalSpace X]
    (hg : NonemptyGdeltaInterior X) (hi : #I ≤ ℵ₁) (S : I → Set X)
    (hs : ∀ i, Small (S i)) : ∃ x, ∀ i, x ∉ S i := by
  classical
  obtain ⟨lo, wf, ho⟩ := Cardinal.exists_ord_eq_type_lt I
  let K := {U : Set X // IsClopen U ∧ U.Nonempty}
  have meet {J : Type} [LinearOrder J] (P : J → K) (hp : Antitone fun j => (P j).val) :
      (⋂ j, (P j).val).Nonempty := by
    cases isEmpty_or_nonempty J
    · simp
    · exact IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed _
        (fun i j => ⟨max i j, hp (le_max_left _ _), hp (le_max_right _ _)⟩)
        (fun i => (P i).property.2) (fun i => (P i).property.1.isClosed.isCompact)
        (fun i => (P i).property.1.isClosed)
  have step (i : I) (P : Iio i → K) (hp : Antitone fun j => (P j).val) :
      ∃ V : K, (∀ j, V.val ⊆ (P j).val) ∧ ∀ x ∈ V.val, x ∉ S i := by
    have : Countable (Iio i) := Cardinal.mk_le_aleph0_iff.mp
      (Cardinal.lt_aleph_one_iff.mp ((Cardinal.mk_Iio_lt i ho).trans_le hi))
    have hn := hg _ (IsGδ.iInter_of_isOpen (fun j => (P j).property.1.isOpen)) (meet P hp)
    obtain ⟨W, hw, ⟨x, hx⟩, hsub, hh⟩ := hs i _ isOpen_interior hn
    obtain ⟨V, hv, hxv, hvw⟩ := exists_isClopen_mem_of_isOpen hw hx
    exact ⟨⟨V, hv, x, hxv⟩, fun j _ hy => mem_iInter.mp
      (interior_subset (hsub (hvw hy))) j, fun _ hy => hh _ (hvw hy)⟩
  let F (i : I) (p : ∀ j < i, K) : K :=
    if h : Antitone (fun j : Iio i => (p j j.property).val) then
      (step i (fun j => p j j.property) h).choose
    else ⟨univ, isClopen_univ, univ_nonempty⟩
  let D : I → K := WellFoundedLT.fix F
  have hd (i : I) : (∀ j < i, (D i).val ⊆ (D j).val) ∧ ∀ x ∈ (D i).val, x ∉ S i := by
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      have hp : Antitone (fun j : Iio i => (D j).val) := by
        intro j k hj
        rcases hj.lt_or_eq with hl | rfl
        · exact (ih k k.property).1 j hl
        · exact Subset.rfl
      have he : D i = F i (fun j _ => D j) := by
        conv_lhs => unfold D
        rw [WellFoundedLT.fix_eq]
      rw [he]
      dsimp only [F]
      rw [dite_eq_left hp]
      have h := (step i (fun j => D j) hp).choose_spec
      exact ⟨fun j hj => h.1 ⟨j, hj⟩, h.2⟩
  obtain ⟨x, hx⟩ := meet D (antitone_iff_forall_lt.mpr (fun _ _ h => (hd _).1 _ h))
  exact ⟨x, fun i => (hd i).2 x (mem_iInter.mp hx i)⟩

private abbrev R := BetaNatRemainder

private instance : CompactSpace R := remainderHomeomorph.symm.compactSpace
private instance : Nonempty R := ⟨remainderHomeomorph.symm (Classical.arbitrary _)⟩
private instance : ZeroDimensionalSpace R :=
  (Homeomorph.zeroDimensionalSpace_iff remainderHomeomorph).mpr inferInstance

private theorem gdelta : NonemptyGdeltaInterior R :=
  NonemptyGdeltaInterior.of_homeomorph remainderHomeomorph
    StoneCechRemainder.nonemptyGdeltaInterior

private theorem size (g : GCHProp) {κ : Cardinal.{0}} (h : κ < 2 ^ 𝔠) : κ ≤ ℵ₁ := by
  have hc : (𝔠 : Cardinal.{0}) = ℵ₁ := by
    rw [← Cardinal.two_power_aleph0, g _ le_rfl, Cardinal.succ_aleph0]
  rw [g _ Cardinal.aleph0_lt_continuum.le, hc] at h
  exact Order.lt_succ_iff.mp h

private theorem square : NonemptyGdeltaInterior (R × R) := by
  rintro A ha ⟨⟨x, y⟩, h⟩
  obtain ⟨W, hw, rfl⟩ := ha.eq_iInter_nat
  choose U V hu hv hx hy hsub using fun i =>
    isOpen_prod_iff.mp (hw i) x y (mem_iInter.mp h i)
  have he : (⋂ i, U i) ×ˢ (⋂ i, V i) ⊆ ⋂ i, W i := by
    rintro ⟨a, b⟩ ⟨ha, hb⟩
    exact mem_iInter.mpr fun i => hsub i ⟨mem_iInter.mp ha i, mem_iInter.mp hb i⟩
  apply Set.Nonempty.mono (interior_mono he)
  rw [interior_prod_eq]
  exact (gdelta _ (IsGδ.iInter_of_isOpen hu) ⟨x, mem_iInter.mpr hx⟩).prod
    (gdelta _ (IsGδ.iInter_of_isOpen hv) ⟨y, mem_iInter.mpr hy⟩)

private theorem singletonND [T1Space X] {f : X → StoneCechRemainder}
    (hf : IsOpenMap f) (x : X) : IsNowhereDense {x} := by
  rw [IsNowhereDense, isClosed_singleton.closure_eq]
  by_contra h
  have he := (ne_empty_iff_nonempty.mp h).subset_singleton_iff.mp
    (interior_subset (s := {x}))
  have ho : IsOpen ({x} : Set X) := he ▸ isOpen_interior
  exact not_isOpen_singleton (f x) (by simpa using hf _ ho)

private theorem cover [T1Space X] {f : X → StoneCechRemainder} (hf : IsOpenMap f) :
    ∃ S : Set (Set X), (∀ A ∈ S, IsNowhereDense A) ∧ ⋃₀ S = univ ∧ #S ≤ #X := by
  refine ⟨range (fun x : X => ({x} : Set X)), ?_, by ext; simp, Cardinal.mk_range_le⟩
  rintro _ ⟨x, rfl⟩
  exact singletonND hf x

/-- The Novák number of the square cannot drop under GCH (TBE-OP-1735). -/
public theorem novak (g : GCHProp) :
    ¬ BetaNatAndUltrafilters.NovakNumberPowersBetaNatRemainderStrictDrop := by
  obtain ⟨S, hs, he, hle⟩ := cover remainderHomeomorph.isOpenMap
  obtain ⟨T, ht, ht', _⟩ := cover
    (remainderHomeomorph.isOpenMap.comp (isOpenMap_fst (X := R) (Y := R)))
  have hr : #R ≤ 2 ^ 𝔠 := by
    refine (Cardinal.mk_subtype_le _).trans ?_
    rw [Cardinal.mk_ultrafilter_of_infinite, Cardinal.mk_nat, Cardinal.two_power_aleph0]
  apply not_lt_of_ge
  apply le_trans (b := 2 ^ 𝔠)
  · exact le_trans (b := #S) (csInf_le' ⟨S, hs, he, rfl⟩) (hle.trans hr)
  refine le_csInf ⟨#T, T, ht, ht', rfl⟩ ?_
  rintro _ ⟨F, hf, hu, rfl⟩
  apply le_of_not_gt
  intro h
  obtain ⟨p, hp⟩ := avoid square (size g h) (fun i : F => i.val)
    (fun i => small_of_nd (hf _ i.property))
  obtain ⟨A, ha, hpa⟩ := mem_sUnion.mp (hu.symm ▸ mem_univ p : p ∈ ⋃₀ F)
  exact hp ⟨A, ha⟩ hpa

private def cluster (s : ℕ → Ultrafilter ℕ) (x : Ultrafilter ℕ) : Set R :=
  {p | Tendsto s (p.val : Filter ℕ) (𝓝 x) ∧ {n | s n ≠ x} ∈ p.val}

private theorem small_cluster (s : ℕ → Ultrafilter ℕ) (x : Ultrafilter ℕ) :
    Small (cluster s x) := by
  rintro U hu ⟨p, hp⟩
  have hbase := ultrafilterBasis_is_basis.induced (Subtype.val : R → Ultrafilter ℕ)
  obtain ⟨_, ⟨_, ⟨A, rfl⟩, rfl⟩, hm, hsub⟩ := hbase.exists_subset_of_mem_open hp hu
  have hi : A.Infinite := by
    intro hf
    exact Ultrafilter.compl_notMem_iff.mpr (show A ∈ p.val from hm)
      (p.property hf.compl_mem_cofinite)
  let t := Nat.nth (· ∈ A)
  have ht (n : ℕ) : t n ∈ A := Nat.nth_mem_of_infinite hi _
  have hj : Function.Injective t := (Nat.nth_strictMono hi).injective
  have find : ∃ B ⊆ A, B.Infinite ∧ ∀ q : R, B ∈ q.val → q ∉ cluster s x := by
    by_contra! hn
    have he (P : Set ℕ) (hP : ∀ q ∈ cluster s x, P ∈ q.val) : ∀ᶠ n in atTop, t n ∈ P := by
      have hfin : (A \ P).Finite := by
        by_contra hi'
        obtain ⟨q, hq, hm⟩ := hn _ sdiff_subset hi'
        exact ((q.val.sdiff_mem_iff).mp hq).2 (hP q hm)
      rw [← Nat.cofinite_eq_atTop]
      exact hj.tendsto_cofinite.eventually hfin.compl_mem_cofinite |>.mono
        (fun n h => by_contra fun h' => h ⟨ht n, h'⟩)
    have hl : Tendsto (s ∘ t) atTop (𝓝 x) :=
      fun W hw => he (s ⁻¹' W) (fun _ h => h.1 hw)
    let := StoneCechNaturals.extremallyDisconnected
    let := SequentiallyDiscreteSpace.of_extremallyDisconnected (X := Ultrafilter ℕ)
    have h1 := SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ hl
    have h2 := he {n | s n ≠ x} (fun _ h => h.2)
    obtain ⟨n, h₁, h₂⟩ := (h1.and h2).exists
    exact h₂ h₁
  obtain ⟨B, hB, hiB, h⟩ := find
  have hjB := (Nat.nth_strictMono hiB).injective
  let q : R := ⟨(hyperfilter ℕ).map (Nat.nth (· ∈ B)),
    hjB.tendsto_cofinite.mono_left hyperfilter_le_cofinite⟩
  refine ⟨{q : R | B ∈ q.val}, (ultrafilter_isOpen_basic B).preimage continuous_subtypeVal,
    ⟨q, (show Nat.nth (· ∈ B) ⁻¹' B ∈ hyperfilter ℕ from
      univ_mem' fun n => Nat.nth_mem_of_infinite hiB n)⟩,
    fun q hq => hsub (mem_of_superset hq hB), h⟩

/-- Under GCH fewer than 2^𝔠 cluster sets cannot cover the remainder (TBE-OP-3734). -/
public theorem clusters (g : GCHProp) :
    PearlA08BetaNatNotUnionFewerThanTwoPowCClusterSets := by
  intro F hf h hu
  have small (i : F) : Small i.val := by
    obtain ⟨x, s, he⟩ := hf i i.property
    rw [he]
    exact small_cluster s x.val
  obtain ⟨p, hp⟩ := avoid gdelta (size g h) _ small
  obtain ⟨A, ha, hpa⟩ := mem_sUnion.mp (hu.symm ▸ mem_univ p : p ∈ ⋃₀ F)
  exact hp ⟨A, ha⟩ hpa

private theorem mapped (x : R) (f : ℕ → ℕ) :
    Small {q : R | x.val.map f = q.val ∨ q.val.map f = x.val} := by
  intro U hu hn
  obtain ⟨V, hv, hne, hsub, h⟩ := small_cluster (fun n => pure (f n)) x.val U hu hn
  have hkill (q : R) (hq : q ∈ V) : q.val.map f ≠ x.val := by
    intro he
    apply h q hq
    constructor
    · have ht := (Ultrafilter.tendsto_pure_self (q.val.map f)).comp
        (show Tendsto f (q.val : Filter ℕ) (q.val.map f : Filter ℕ) from le_rfl)
      rwa [he] at ht
    · apply univ_mem'
      intro n
      change pure (f n) ≠ x.val
      intro he'
      have ha : ({f n} : Set ℕ) ∈ x.val := by rw [← he']; simp
      exact Ultrafilter.compl_notMem_iff.mpr ha
        (x.property (finite_singleton _).compl_mem_cofinite)
  by_cases hm : ∃ y : R, x.val.map f = y.val
  · obtain ⟨y, hy⟩ := hm
    obtain ⟨W, hw, hw', hs, ha⟩ := small_of_nd (singletonND remainderHomeomorph.isOpenMap y)
      V hv hne
    refine ⟨W, hw, hw', hs.trans hsub, fun q hq => ?_⟩
    rintro (he | he)
    · exact ha q hq (Subtype.ext (he.symm.trans hy))
    · exact hkill q (hs hq) he
  · exact ⟨V, hv, hne, hsub, fun q hq => fun h =>
      h.elim (fun he => hm ⟨q, he⟩) (hkill q hq)⟩

/-- Under GCH a small family has a common Rudin–Keisler incomparable
partner (TBE-OP-0987). -/
public theorem incomparable (g : GCHProp) :
    PearlS15RkIncomparablePartnerFewerThanTwoPowC := by
  intro F hf
  have hle : #(F × (ℕ → ℕ)) ≤ ℵ₁ := by
    have hc : (𝔠 : Cardinal.{0}) = ℵ₁ := by
      rw [← Cardinal.two_power_aleph0, g _ le_rfl, Cardinal.succ_aleph0]
    simp only [Cardinal.mk_prod, Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.mk_nat,
      Cardinal.aleph0_power_aleph0, hc]
    exact (mul_le_mul' (size g hf) le_rfl).trans_eq
      (Cardinal.mul_eq_self Cardinal.aleph0_lt_aleph_one.le)
  obtain ⟨p, hp⟩ := avoid gdelta hle _ (fun i => mapped i.1.val i.2)
  refine ⟨p, fun q hq => ⟨?_, ?_⟩⟩
  · rintro ⟨f, hf⟩
    exact hp (⟨q, hq⟩, f) (Or.inl hf)
  · rintro ⟨f, hf⟩
    exact hp (⟨q, hq⟩, f) (Or.inr hf)

end TopologyByExample.OpenProblems.Resolved.RemainderClopenAvoidance
