/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Poset
public import TopologyByExample.Forcing.ProperModels.Bounded
public import TopologyByExample.Forcing.SilverModels.Fusion
import TopologyByExample.Forcing.Internal.ElementarySeparation
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Proper.LaverDecision

/-!
# Silver forcing

The conditions of Silver forcing are the partial functions from `ω` to `2` with infinitely many
free places, and larger functions are stronger. By fusion the poset is finitely decisive. So it is
proper, it satisfies the isomorphism condition, and its extensions have the slalom property.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Silver

open TransitiveModel ProperIteration PartitionForcing PPointLimit

variable {f g : ZFSet.{u}}

/-- The empty function is a condition. -/
theorem isSilver_empty : IsSilver (∅ : ZFSet.{u}) :=
  ⟨ZFSet.empty_subset _, fun _ _ _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim,
    fun n hn ↦ ⟨n, hn, fun _ h ↦ h, fun _ _ ↦ ZFSet.notMem_empty _⟩⟩

/-- The formulas for the conditions of Silver forcing and their order. -/
@[expose] noncomputable def silverBounded (M : CTM.{u}) : BoundedPoset M where
  env := fun | 0 => cells | 1 => ZFSet.omega | _ => zfNat 2
  env_mem := by
    rintro (_ | _ | i)
    exacts [cells_mem, omega_mem, trans omega_mem (zfNat_mem_omega 2)]
  C := fun ρ ↦ ρ 0 ⊆ ρ 1 ∧ (∀ i ∈ ρ 2, ∀ b ∈ ρ 3, ∀ c ∈ ρ 3, ZFSet.pair i b ∈ ρ 0 →
    ZFSet.pair i c ∈ ρ 0 → b = c) ∧ ∀ n ∈ ρ 2, ∃ m ∈ ρ 2, n ⊆ m ∧ ∀ b ∈ ρ 3, ZFSet.pair m b ∉ ρ 0
  C_def := (PureDelta0.subset 0 1).and ((PureDelta0.ball 2 (.ball 4 (.ball 5
    ((PureDelta0.pair_mem 2 1 3).imp ((PureDelta0.pair_mem 2 0 3).imp (.eq 1 0)))))).and
      (.ball 2 (.bex 3 ((PureDelta0.subset 1 0).and (.ball 5 (PureDelta0.pair_mem 1 0 3).not)))))
  L := fun ρ ↦ ρ 1 ⊆ ρ 0
  L_def := .subset 1 0
  refl := fun _ _ _ _ h ↦ h
  trans := fun _ _ _ _ _ _ _ _ _ h h' _ hz ↦ h (h' hz)
  empty := isSilver_empty
  le_empty := fun _ _ _ ↦ ZFSet.empty_subset _

/-- Conditions are subsets of the set used for coding. -/
theorem IsSilver.subset_base (hf : IsSilver f) : f ⊆ base := fun z hz ↦ by
  obtain ⟨i, hi, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
  exact ZFSet.mem_union.mpr (.inl (ZFSet.pair_mem_prod.mpr
    ⟨hi, isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hb⟩))

section Poset

variable {M : CTM.{u}} {V : Set ZFSet.{u}} [TransitiveModel V] (hV : M.carrier ⊆ V)

/-- Silver forcing in a model which contains `M`. -/
@[expose] noncomputable def silver : ForcingPoset V := (silverBounded M).poset hV

/-- The conditions of Silver forcing. -/
theorem mem_silver : f ∈ (silver hV).P ↔ f ∈ V ∧ IsSilver f :=
  (BoundedPoset.mem_poset hV).trans
    ⟨fun h ↦ ⟨h.1, h.2.2⟩, fun h ↦ ⟨h.1, h.2.subset_base, h.2⟩⟩

/-- The order of Silver forcing. -/
theorem silver_le : (silver hV).Le f g ↔ (f ∈ V ∧ IsSilver f) ∧ (g ∈ V ∧ IsSilver g) ∧ g ⊆ f := by
  constructor
  · exact fun h ↦ ⟨(mem_silver hV).mp h.mem_left, (mem_silver hV).mp h.mem_right,
      ((BoundedPoset.poset_le hV).mp h).2.2.2.2⟩
  · rintro ⟨hf, hg, h⟩
    exact (BoundedPoset.poset_le hV).mpr ⟨hf.1, hg.1, ⟨hf.2.subset_base, hf.2⟩,
      ⟨hg.2.subset_base, hg.2⟩, h⟩

omit hV in
/-- Externally finite subsets of a submodel belong to it. -/
theorem mem_of_finite {θ N x : ZFSet.{u}} (hm : Model V θ N) (hne : ∃ a, a ∈ N)
    (hf : {z | z ∈ x}.Finite) (hx : x ⊆ N) : x ∈ N := by
  have key (S : Set ZFSet.{u}) (hS : S.Finite) : ∀ x : ZFSet.{u}, {z | z ∈ x} = S → x ⊆ N →
      x ∈ N := by
    induction S, hS using Set.Finite.induction_on with
    | empty =>
      intro x hx _
      rw [(ZFSet.eq_empty x).mpr fun z hz ↦ (Set.ext_iff.mp hx z).mp hz]
      exact elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 hne ZFSet.omega_zero
    | @insert a S ha _ ih =>
      intro x hx hxN
      have hy : {z | z ∈ ZFSet.sep (· ≠ a) x} = S := by
        ext z
        have := Set.ext_iff.mp hx z
        simp only [Set.mem_ofPred_eq, Set.mem_insert_iff, ZFSet.mem_sep] at this ⊢
        rw [this]
        exact ⟨fun h ↦ h.1.resolve_left h.2, fun h ↦ ⟨.inr h, fun he ↦ ha (he ▸ h)⟩⟩
      have hax : a ∈ x := (Set.ext_iff.mp hx a).mpr (.inl rfl)
      have he : x = insert a (ZFSet.sep (· ≠ a) x) := by
        ext z
        rw [ZFSet.mem_insert_iff, ZFSet.mem_sep]
        exact ⟨fun h ↦ or_iff_not_imp_left.mpr fun hn ↦ ⟨h, hn⟩,
          fun h ↦ h.elim (fun h ↦ h ▸ hax) (·.1)⟩
      rw [he]
      exact elemSubmodel_insert_mem hm.mem hm.regular hm.omega hm.elem.2.2 (hxN hax)
        (ih _ hy fun z hz ↦ hxN (ZFSet.mem_sep.mp hz).1)
  exact key _ hf x rfl hx

/-- **Silver forcing is finitely decisive.** -/
theorem silver_finitelyDecisive : FinitelyDecisive V (silver hV) := by
  intro θ N hm _ _ D hD hDN hdense p hpN hp
  have hNV := hm.elem.1
  have hP := (silver hV).P_mem
  have hne : ∃ a, a ∈ N := ⟨p, hpN⟩
  have hωs := elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 hne
  have h2ω : zfNat.{u} 2 ⊆ ZFSet.omega :=
    isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2)
  let E := ZFSet.sep (fun r ↦ r ∈ (silver hV).P) N
  have hEi {r} : r ∈ E ↔ r ∈ N ∧ IsSilver r := ZFSet.mem_sep.trans
    (and_congr_right fun h ↦ (mem_silver hV).trans (and_iff_right (trans hNV h)))
  have hpool : Pool V E D := by
    refine ⟨sep_mem_of_definable (by zfdef) hNV, hD, fun f hf ↦ (hEi.mp hf).2,
      fun f hf F hF s hs hfr ↦ ?_, fun f hf F hF ↦ ?_, fun n hn r hr ↦ ?_⟩
    · obtain ⟨hf, hfs⟩ := hEi.mp hf
      obtain ⟨-, hFω, hfin⟩ := (mem_b3FinSubsetsIn omega_mem).mp hF
      have hsN : s ∈ N := by
        refine mem_of_finite hm hne ?_ fun z hz ↦ ?_
        · refine (hfin.finite.image fun i ↦ ZFSet.pair i (apply s i)).subset fun z hz ↦ ?_
          obtain ⟨i, hi, b, -, rfl⟩ := ZFSet.mem_prod.mp (hs.1 hz)
          exact ⟨i, hi, congrArg (ZFSet.pair i) (apply_eq_of_mem (isFunction_of_isFunc hs) hz)⟩
        · obtain ⟨i, hi, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hs.1 hz)
          exact elemSubmodel_pair_mem hm.mem hm.regular hm.omega hm.elem.2.2 (hωs (hFω hi))
            (hωs (h2ω hb))
      exact hEi.mpr ⟨elemSubmodel_union_mem hm.mem hm.regular hm.omega hm.elem.2.2 hf hsN,
        hfs.union hF hs fun i b c hb hc ↦
          (hfr i (ZFSet.pair_mem_prod.mp (hs.1 hc)).1 b
            (ZFSet.pair_mem_prod.mp (hfs.1 hb)).2 hb).elim⟩
    · obtain ⟨hf, hfs⟩ := hEi.mp hf
      obtain ⟨-, hFω, hfin⟩ := (mem_b3FinSubsetsIn omega_mem).mp hF
      have hFN : F ∈ N := mem_of_finite hm hne hfin.finite fun z hz ↦ hωs (hFω hz)
      refine hEi.mpr ⟨elemSubmodel_sep_mem_of_pureDelta0 hm.mem hm.regular hm.omega hm.elem hf
        (.ball 1 (.ball 3 (PureDelta0.isPair 1 0 2).not)) [F, zfNat 2] ?_ fun _ _ ↦ Iff.rfl,
          hfs.mono cut_subset⟩
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      rintro _ (rfl | rfl)
      exacts [hFN, hωs (zfNat_mem_omega 2)]
    · obtain ⟨hrN, hr⟩ := ZFSet.mem_sep.mp hr
      obtain ⟨a, ha, hl⟩ := hdense n hn r hrN hr
      exact ⟨a, ZFSet.mem_sep.mpr (hDN _ _ ha), ha, ((silver_le hV).mp hl).2.2⟩
  obtain ⟨q, hq, hqs, hpq, A, hA, hAD, h⟩ :=
    hpool.exists_fusion (hEi.mpr ⟨hpN, ((mem_silver hV).mp hp).2⟩)
  refine ⟨q, (silver_le hV).mpr ⟨⟨hq, hqs⟩, (mem_silver hV).mp hp, hpq⟩, A, hA, hAD, fun n ↦
    ⟨(h n).1, fun r hr ↦ ?_⟩⟩
  obtain ⟨hr, -, hqr⟩ := (silver_le hV).mp hr
  obtain ⟨a, ha, r', hr', hrs', hrr', har'⟩ := (h n).2 r hr.1 hr.2 hqr
  exact ⟨a, ha, r', (mem_silver hV).mpr ⟨hr', hrs'⟩,
    (silver_le hV).mpr ⟨⟨hr', hrs'⟩, hr, hrr'⟩,
    (silver_le hV).mpr ⟨⟨hr', hrs'⟩, (mem_silver hV).mp (hDN _ _ (hAD ha)).2, har'⟩⟩

/-- Silver forcing is proper. -/
theorem isProperIn_silver : IsProperIn V (silver hV) := (silver_finitelyDecisive hV).isProper

/-- **The isomorphism condition** for Silver forcing. -/
theorem isPicIn_silver : IsPicIn V (silver hV) :=
  BoundedPoset.isPicIn_poset hV (isProperIn_silver hV)

end Poset

end TopologyByExample.Forcing.Silver
