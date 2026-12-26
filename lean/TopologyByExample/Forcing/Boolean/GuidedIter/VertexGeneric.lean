/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Elementary.Generic
public import TopologyByExample.Forcing.Boolean.GuidedIter.StageZeroEmbed
public import TopologyByExample.Forcing.Capture.Frame.Traces.Positive
public import TopologyByExample.Forcing.Capture.Frame.Vertices.Reading

/-!
# Generic filters from tuples of vertices

For a vertex construction in a countable elementary submodel, each finite
tuple of distinct vertices outside the model induces a generic filter over it.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.GuidedIter

open TransitiveModel CaptureVertices Elementary

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- The filter on `c.forest.power l` induced by a tuple `t` relative to `K`. -/
def tupleFilter (c : Construction V) (l : ℕ) (t K : ZFSet.{u}) : Set ZFSet.{u} :=
  { p | p ∈ (c.forest.power l).P ∧ p ∈ K ∧ On (zfNat l) t p }

/-- Membership in `tupleFilter`. -/
theorem mem_tupleFilter {c : Construction V} {l : ℕ} {t K p : ZFSet.{u}} :
    p ∈ tupleFilter c l t K ↔ p ∈ (c.forest.power l).P ∧ p ∈ K ∧ On (zfNat l) t p :=
  Iff.rfl

/-- A countable elementary submodel containing the stage-zero vertex construction. -/
structure StageZeroModel (c : Construction V) (θ K : ZFSet.{u}) : Prop
    extends CountableElemModel V θ K where
  /-- Initial countable forest belongs to `K`. -/
  base_mem : c.base ∈ K
  /-- Transfinite recursion sequence belongs to `K`. -/
  seq_mem : c.sequence ∈ K
  /-- `c.sequence` is a function from `ω₁^V` into `states V`. -/
  seq_func : ZFSet.IsFunc (aleph1In V) (states V) c.sequence
  /-- Final forest `c.J` belongs to `K`. -/
  J_mem : c.J ∈ K
  /-- Final vertex set `c.X` belongs to `K`. -/
  X_mem : c.X ∈ K
  /-- Full binary tree `rndBinSeqs` belongs to `K`. -/
  rnd_mem : rndBinSeqs.{u} ∈ K
  /-- Finite power posets belong to `K`. -/
  power_mem : ∀ l : ℕ,
    (c.forest.power l).P ∈ K ∧ (c.forest.power l).le ∈ K ∧ (c.forest.power l).one ∈ K
  /-- Finite powers of `c.X` belong to `K`. -/
  tuples_mem : ∀ l : ℕ, ZFSet.funs (zfNat l) c.X ∈ K

namespace StageZeroModel

variable {c : Construction V} {θ K : ZFSet.{u}} (hM : StageZeroModel c θ K)
include hM

/-- `c.old β ⊆ K` for every `β ∈ K ∩ ω₁^V`. -/
theorem old_sub {β : ZFSet.{u}} (hβK : β ∈ K) (hβ : β ∈ aleph1In V) : c.old β ⊆ K := by
  intro x hx
  obtain ⟨ξ, hξβ, rfl⟩ := mem_gather.mp hx
  have hξK : ξ ∈ K := hM.countable_sub hβK (isCountableIn_of_mem_aleph1In hβ) hξβ
  exact hM.lookup (hM.lookup hM.seq_mem hξK) (hM.omega_sub (zfNat_mem_omega 2))

/-- No point of `c.X \ K` lies in the intersection of two incompatible trees from `c.J ∩ K`. -/
theorem disjoint_outside {S T x : ZFSet.{u}} (hS : S ∈ c.J) (hT : T ∈ c.J)
    (hSK : S ∈ K) (hTK : T ∈ K) (hnc : ¬ Common c.J S T)
    (hx : x ∈ c.X) (hxK : x ∉ K) : ¬ (InTreeBody x S ∧ InTreeBody x T) := by
  have find_stage (U : ZFSet.{u}) (hU : U ∈ c.J) (hUK : U ∈ K) :
      ∃ α ∈ K, α ∈ aleph1In V ∧ U ∈ c.before α := by
    have hD : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
        ρ 0 ∈ ρ 1 ∧ (ρ 2 ∈ ρ 3 ∨ ∃ ξ ∈ ρ 0,
          ∃ p ∈ ρ 4, ∃ u ∈ p, ∃ s ∈ u, p = ZFSet.pair ξ s ∧
            ∃ q ∈ s, ∃ v ∈ q, ∃ t ∈ v, q = ZFSet.pair (ρ 5) t ∧ ρ 2 ∈ t) := by
      pure_delta0
    obtain ⟨α, hαK, hα1, hUα⟩ := hM.find hD
      [aleph1In V, U, c.base, c.sequence, zfNat 0]
      (by simp [hM.first, hUK, hM.base_mem, hM.seq_mem, hM.omega_sub (zfNat_mem_omega 0)])
      (P := fun α ↦ α ∈ aleph1In V ∧ U ∈ c.before α) (fun α _ ↦ by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ, mem_history]
        refine and_congr_right fun _ ↦ or_congr_right (exists_congr fun ξ ↦ and_congr_right
          fun hξ ↦ ?_)
        have hξ1 : ξ ∈ aleph1In V := isOrdinal_aleph1In.isTransitive _ ‹_› hξ
        have hsf := isFunction_of_isFunc hM.seq_func
        have hst := ZFSet.mem_funs.mp (apply_mem_codomain hM.seq_func hξ1)
        constructor
        · rintro ⟨p, hp, _, _, s, _, rfl, q, hq, _, _, t, _, rfl, hm⟩
          have hs := apply_eq_of_mem hsf hp
          rw [apply_eq_of_mem (isFunction_of_isFunc hst) (hs ▸ hq)]
          exact hm
        · intro hm
          have hp := graph hM.seq_func hξ1
          have hq := graph hst (zfNat_mem_iff.mpr (by decide : 0 < 3))
          exact ⟨_, hp, {ξ, _}, ZFSet.mem_pair.mpr (.inr rfl), _, ZFSet.mem_pair.mpr (.inr rfl),
            rfl, _, hq, {zfNat 0, _}, ZFSet.mem_pair.mpr (.inr rfl), _,
            ZFSet.mem_pair.mpr (.inr rfl), rfl, hm⟩)
      (by
        rcases mem_history.mp hU with hb | ⟨ξ, hξ, hm⟩
        · exact ⟨∅, hM.toHThetaSize.empty,
            isOrdinal_aleph1In.mem_trans ZFSet.omega_zero omega_mem_aleph1In,
            mem_history.mpr (.inl hb)⟩
        · exact ⟨insert ξ ξ, hM.toHThetaSize.ordinal
            (hM.regular.1.1.mem_trans (isLimitOrdinal_aleph1In.2.2 ξ hξ) hM.large),
            isLimitOrdinal_aleph1In.2.2 ξ hξ,
            mem_history.mpr (.inr ⟨ξ, ZFSet.mem_insert ξ ξ, hm⟩)⟩)
    exact ⟨α, hαK, hα1, hUα⟩
  obtain ⟨α₁, hα₁K, hα₁, hS₁⟩ := find_stage S hS hSK
  obtain ⟨α₂, hα₂K, hα₂, hT₂⟩ := find_stage T hT hTK
  let α := α₁ ∪ α₂
  have hαK : α ∈ K := hM.union hα₁K hα₂K
  have hα : α ∈ aleph1In V := by
    rcases (isOrdinal_aleph1In.mem hα₁).subset_total (isOrdinal_aleph1In.mem hα₂) with h | h
    · have heq : α = α₂ := ZFSet.ext fun z ↦
        ⟨fun hz ↦ (ZFSet.mem_union.mp hz).elim (fun h1 ↦ h h1) id,
         fun hz ↦ ZFSet.mem_union.mpr (.inr hz)⟩
      rw [heq]; exact hα₂
    · have heq : α = α₁ := ZFSet.ext fun z ↦
        ⟨fun hz ↦ (ZFSet.mem_union.mp hz).elim id (fun h2 ↦ h h2),
         fun hz ↦ ZFSet.mem_union.mpr (.inl hz)⟩
      rw [heq]; exact hα₁
  obtain ⟨ξ, hξ, rfl⟩ := c.mem_X_iff.mp hx
  have hξK : ξ ∉ K := fun h ↦
    hxK (hM.lookup (hM.lookup hM.seq_mem h) (hM.omega_sub (zfNat_mem_omega 2)))
  have hαsub : α ⊆ K := hM.countable_sub hαK (isCountableIn_of_mem_aleph1In hα)
  have hαξ : α ∈ ξ := by
    rcases (isOrdinal_aleph1In.mem hα).mem_trichotomous (isOrdinal_aleph1In.mem hξ) with h | h | h
    · exact h
    · exact (hξK (h ▸ hαK)).elim
    · exact (hξK (hαsub h)).elim
  exact c.disjoint_late hξ hαξ
    (history_mono (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) hS₁)
    (history_mono (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) hT₂) hnc

/-- Every tuple of `l` distinct points in `c.X \ K` induces a `(K, J^l)`-generic filter. -/
theorem vertex_generic (l : ℕ) {t : ZFSet.{u}}
    (htf : ZFSet.IsFunc (zfNat l) c.X t) (hdist : Distinct (zfNat l) t)
    (hav : CaptureVertices.Avoids (zfNat l) t K) :
    IsElemGeneric (c.forest.power l) K (tupleFilter c l t K) := by
  obtain ⟨hPK, hLK, h1K⟩ := hM.power_mem l
  have hlK : zfNat.{u} l ∈ K := hM.omega_sub (zfNat_mem_omega l)
  have h2K : zfNat.{u} 2 ∈ K := hM.omega_sub (zfNat_mem_omega 2)
  have hmeet : ∀ A ∈ K, A ⊆ K → IsCountableIn V A → (c.forest.power l).IsMaxAntichain A →
      ∃ a ∈ tupleFilter c l t K, a ∈ A := by
    intro A hAK hAsub _ hAmax
    have hpred : Predense c.J (zfNat l) A :=
      ⟨fun d hd ↦ c.forest.mem_power.mp (hAmax.1.1 hd), fun p hp ↦
        let ⟨a, ha, u, _, hup, hua⟩ := hAmax.2 p (c.forest.mem_power.mpr hp)
        ⟨a, ha, (c.forest.compat_iff hp (c.forest.mem_power.mp (hAmax.1.1 ha))).mp
          ⟨u, hup.mem_left, hup, hua⟩⟩⟩
    obtain ⟨β₀, hβ₀, hβ₀m⟩ := c.meeting (zfNat_mem_omega l) (hM.inside hAK) hpred
    have hD : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
        ρ 0 ∈ ρ 1 ∧ ∀ u ∈ ρ 2,
          (∀ i ∈ ρ 3, ∀ j ∈ ρ 3, ∀ x ∈ ρ 8, ZFSet.pair i x ∈ u → ZFSet.pair j x ∈ u → i = j) →
          (∀ i ∈ ρ 3, ∀ x ∈ ρ 8, ZFSet.pair i x ∈ u →
            ∀ ξ ∈ ρ 0, ∀ p ∈ ρ 4, ∀ a ∈ p, ∀ st ∈ a, p = ZFSet.pair ξ st →
              ¬ ZFSet.pair (ρ 5) x ∈ st) →
          ∃ d ∈ ρ 6, ∀ i ∈ ρ 3, ∀ x ∈ ρ 8, ∀ T ∈ ρ 9,
            ZFSet.pair i x ∈ u → ZFSet.pair i T ∈ d → ∀ s ∈ ρ 7, s ⊆ x → s ∈ T := by
      pure_delta0
    obtain ⟨β, hβK, hβ1, hβm⟩ := hM.find hD
      [aleph1In V, ZFSet.funs (zfNat l) c.X, zfNat l, c.sequence, zfNat 2, A, rndBinSeqs.{u},
        c.X, c.J]
      (by simp [hM.first, hM.tuples_mem l, hlK, hM.seq_mem, h2K, hAK, hM.rnd_mem,
        hM.X_mem, hM.J_mem])
      (P := fun β ↦ β ∈ aleph1In V ∧ ∀ u ∈ ZFSet.funs (zfNat l) c.X,
        Distinct (zfNat l) u → CaptureVertices.Avoids (zfNat l) u (c.old β) →
        ∃ d ∈ A, On (zfNat l) u d)
      (fun β _ ↦ by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ, Distinct, CaptureVertices.Avoids, On, InTreeBody, mem_gather]
        refine and_congr_right fun hβ1 ↦ forall_congr' fun u ↦ imp_congr_right fun hu ↦ ?_
        have huf := ZFSet.mem_funs.mp hu
        have huFn := isFunction_of_isFunc huf
        have hdistIff :
            (∀ i ∈ zfNat l, ∀ j ∈ zfNat l, ∀ x ∈ c.X,
              ZFSet.pair i x ∈ u → ZFSet.pair j x ∈ u → i = j) ↔
            (∀ i ∈ zfNat l, ∀ j ∈ zfNat l, apply u i = apply u j → i = j) :=
          ⟨fun h i hi j hj he ↦ h i hi j hj (apply u i) (apply_mem_codomain huf hi)
              (graph huf hi) (he ▸ graph huf hj),
           fun h i hi j hj x _ h1 h2 ↦ h i hi j hj
              ((apply_eq_of_mem huFn h1).trans (apply_eq_of_mem huFn h2).symm)⟩
        have havIff :
            (∀ i ∈ zfNat l, ∀ x ∈ c.X, ZFSet.pair i x ∈ u →
              ∀ ξ ∈ β, ∀ p ∈ c.sequence, ∀ a ∈ p, ∀ st ∈ a, p = ZFSet.pair ξ st →
                ¬ ZFSet.pair (zfNat 2) x ∈ st) ↔
            (∀ i ∈ zfNat l, ¬ ∃ ξ ∈ β, apply (apply c.sequence ξ) (zfNat 2) = apply u i) :=
          ⟨fun h i hi ⟨ξ, hξ, he⟩ ↦
              h i hi (apply u i) (apply_mem_codomain huf hi) (graph huf hi) ξ hξ
                (ZFSet.pair ξ (apply c.sequence ξ))
                (graph hM.seq_func (isOrdinal_aleph1In.isTransitive _ hβ1 hξ))
                {ξ, apply c.sequence ξ} (ZFSet.mem_pair.mpr (.inr rfl))
                (apply c.sequence ξ) (ZFSet.mem_pair.mpr (.inr rfl)) rfl
                (he ▸ graph (ZFSet.mem_funs.mp (apply_mem_codomain hM.seq_func
                    (isOrdinal_aleph1In.isTransitive _ hβ1 hξ)))
                  (zfNat_mem_iff.mpr (by decide : 2 < 3))),
           fun h i hi x _ hix ξ hξ p hp _ _ st _ hpe h2 ↦
              h i hi ⟨ξ, hξ, (apply_eq_of_mem
                (isFunction_of_isFunc (ZFSet.mem_funs.mp (apply_mem_codomain hM.seq_func
                  (isOrdinal_aleph1In.isTransitive _ hβ1 hξ))))
                ((apply_eq_of_mem (isFunction_of_isFunc hM.seq_func) (hpe ▸ hp)).symm ▸ h2)).trans
                (apply_eq_of_mem huFn hix).symm⟩⟩
        refine imp_congr hdistIff (imp_congr havIff (exists_congr fun d ↦
          and_congr_right fun hdA ↦ ?_))
        have hdf := c.forest.mem_power.mp (hAmax.1.1 hdA)
        have hdFn := isFunction_of_isFunc hdf
        exact ⟨fun h i hi s hs hsx ↦ h i hi (apply u i) (apply_mem_codomain huf hi)
            (apply d i) (apply_mem_codomain hdf hi) (graph huf hi) (graph hdf hi) s hs hsx,
          fun h i hi x _ T _ hix hiT s hs hsx ↦ by
            rw [← apply_eq_of_mem hdFn hiT]
            exact h i hi s hs (by rwa [apply_eq_of_mem huFn hix])⟩)
      ⟨β₀, hM.toHThetaSize.ordinal (hM.regular.1.1.mem_trans hβ₀ hM.large), hβ₀,
        fun u hu hd ha ↦ hβ₀m u (ZFSet.mem_funs.mp hu) hd ha⟩
    have hOld : CaptureVertices.Avoids (zfNat l) t (c.old β) := fun i hi h ↦
      hav i hi (hM.old_sub hβK hβ1 h)
    obtain ⟨d, hdA, hdt⟩ := hβm t (ZFSet.mem_funs.mpr htf) hdist hOld
    exact ⟨d, ⟨hAmax.1.1 hdA, hAsub hdA, hdt⟩, hdA⟩
  refine isElemGeneric_of_meets_maxAntichain (c.ccc l) hM.toCountableElemModel.toElemModel
    hPK hLK (fun _ hp ↦ ⟨hp.1, hp.2.1⟩) ⟨(c.forest.power l).one_mem_P, h1K,
      CaptureTraces.on_full c l t⟩
    (fun hp hqP hqK hl ↦ ⟨hqP, hqK, hp.2.2.mono (c.forest.le_iff.mp hl).2.2⟩) ?_ hmeet
  intro p q hp hq
  let E := ZFSet.sep (fun r ↦ ((c.forest.power l).Le r p ∧ (c.forest.power l).Le r q) ∨
    ¬ (c.forest.power l).Compat r p ∨ ¬ (c.forest.power l).Compat r q) (c.forest.power l).P
  have hD0 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      (ZFSet.pair (ρ 0) (ρ 3) ∈ ρ 2 ∧ ZFSet.pair (ρ 0) (ρ 4) ∈ ρ 2) ∨
      (¬ ∃ u ∈ ρ 1, ZFSet.pair u (ρ 0) ∈ ρ 2 ∧ ZFSet.pair u (ρ 3) ∈ ρ 2) ∨
      (¬ ∃ u ∈ ρ 1, ZFSet.pair u (ρ 0) ∈ ρ 2 ∧ ZFSet.pair u (ρ 4) ∈ ρ 2) := by
    pure_delta0
  have hEK : E ∈ K := hM.sep hD0 [(c.forest.power l).P, (c.forest.power l).le, p, q]
    (by simp [hPK, hLK, hp.2.1, hq.2.1]) hPK fun _ _ ↦ by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      rfl
  have hED : (c.forest.power l).IsDense E := fun r hr ↦ by
    by_cases h1 : (c.forest.power l).Compat r p
    · obtain ⟨u, huP, hur, hup⟩ := h1
      by_cases h2 : (c.forest.power l).Compat u q
      · obtain ⟨v, hvP, hvu, hvq⟩ := h2
        exact ⟨v, ZFSet.mem_sep.mpr ⟨hvP, .inl ⟨hvu.trans hup, hvq⟩⟩, hvu.trans hur⟩
      · exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, .inr (.inr h2)⟩, hur⟩
    · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inr (.inl h1)⟩, (c.forest.power l).le_refl r hr⟩
  obtain ⟨A, hAK, hAE, hAsubK, hAcnt, hAmax⟩ :=
    exists_elem_maxAntichain (c.ccc l) hM.toCountableElemModel.toElemModel hPK hLK hEK
      ZFSet.sep_subset hED
  obtain ⟨r, hr, hrA⟩ := hmeet A hAK hAsubK hAcnt hAmax
  have compat_of_on (a b : ZFSet.{u}) (ha : a ∈ tupleFilter c l t K)
      (hb : b ∈ tupleFilter c l t K) : (c.forest.power l).Compat a b := by
    have haf := c.forest.mem_power.mp ha.1; have hbf := c.forest.mem_power.mp hb.1
    refine (c.forest.compat_iff haf hbf).mpr fun i hi ↦ ?_
    by_contra hnc
    have hiK : i ∈ K := hM.omega_sub (isOrdinal_omega.isTransitive.mem_trans hi (zfNat_mem_omega l))
    exact hM.disjoint_outside (apply_mem_codomain haf hi) (apply_mem_codomain hbf hi)
      (hM.lookup ha.2.1 hiK) (hM.lookup hb.2.1 hiK) hnc
      (apply_mem_codomain htf hi) (hav i hi) ⟨ha.2.2 i hi, hb.2.2 i hi⟩
  rcases (ZFSet.mem_sep.mp (hAE hrA)).2 with ⟨hrp, hrq⟩ | hno | hno
  · exact ⟨r, hr, hrp, hrq⟩
  · exact (hno (compat_of_on r p hr hp)).elim
  · exact (hno (compat_of_on r q hr hq)).elim

end StageZeroModel

end TopologyByExample.Forcing.GuidedIter
