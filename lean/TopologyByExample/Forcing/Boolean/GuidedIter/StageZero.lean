/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Elementary.Generic
public import TopologyByExample.Forcing.Boolean.GuidedIter.StageZeroEmbed
public import TopologyByExample.Forcing.CaptureTraces.Positive
public import TopologyByExample.Forcing.CaptureVertices.Reading

/-!
# Stage zero: vertex-tuple generics and the extension property

For a `CaptureVertices.Construction V` whose data belong to a countable elementary
submodel `K ≺ H(θ)^V`:
1. Any tuple `t` of `l` distinct points in `c.X \ K` induces a `(K, J^l)`-generic
   filter `tupleFilter c l t K`.
2. The extension property holds for `dropRightEmbed c n k`.
3. `stageZero_slalom` re-exports the Sacks/slalom property `c.slalom`.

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

omit hM in
private theorem exists_fresh_tuple (k : ℕ) {A : ZFSet.{u}} (hAM : A ∈ V)
    (hAcnt : IsCountableIn V A) (hAX : A ⊆ c.X) (f : Fin k → ZFSet.{u}) (hf : ∀ j, f j ∈ c.J) :
    ∃ y : ZFSet.{u}, ZFSet.IsFunc (zfNat k) c.X y ∧ Distinct (zfNat k) y ∧
      CaptureVertices.Avoids (zfNat k) y A ∧
      ∀ j : Fin k, InTreeBody (apply y (zfNat j.val)) (f j) := by
  induction k with
  | zero =>
    refine ⟨zfFinSeq 0 Fin.elim0, tuple_func (fun i ↦ i.elim0),
      fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
      fun j ↦ j.elim0⟩
  | succ k ih =>
    obtain ⟨y, hyf, hyd, hya, hyb⟩ := ih (fun j ↦ f j.castSucc) (fun j ↦ hf j.castSucc)
    have hYM : ran y ∈ V := ran_mem (func_mem (zfNat_mem_omega k) c.mem_X hyf)
    have hYcnt : IsCountableIn V (ran y) :=
      countable_range (trans omega_mem (zfNat_mem_omega k)) (countable_index (zfNat_mem_omega k))
        (func_mem (zfNat_mem_omega k) c.mem_X hyf) hyf
    have hYX : ran y ⊆ c.X := fun _ h ↦ let ⟨_, h'⟩ := mem_ran.mp h
      (ZFSet.pair_mem_prod.mp (hyf.1 h')).2
    obtain ⟨z, hzX, hzNot, hzB⟩ := c.fresh (hf (Fin.last k)) (union_mem hAM hYM)
      (isCountableIn_union hAM hYM hAcnt hYcnt)
      (fun _ h ↦ (ZFSet.mem_union.mp h).elim (fun h ↦ hAX h) (fun h ↦ hYX h))
    let g : Fin (k + 1) → ZFSet.{u} := Fin.snoc (fun j : Fin k ↦ apply y (zfNat j.val)) z
    have hgf (j : Fin (k + 1)) : g j ∈ c.X := by
      refine Fin.lastCases ?_ ?_ j
      · simpa [g] using hzX
      · intro i; simpa [g] using apply_mem_codomain hyf (index_mem i)
    refine ⟨zfFinSeq (k + 1) g, tuple_func hgf, fun i hi j hj heq ↦ ?_, fun i hi hmem ↦ ?_, ?_⟩
    · obtain ⟨i, rfl⟩ := index_cases hi; obtain ⟨j, rfl⟩ := index_cases hj
      rw [tuple_apply, tuple_apply] at heq
      revert heq
      refine Fin.lastCases ?_ ?_ i
      · refine Fin.lastCases (fun _ ↦ rfl) (fun j' heq' ↦ ?_) j
        simp only [g, Fin.snoc_last, Fin.snoc_castSucc] at heq'
        exact (hzNot (ZFSet.mem_union.mpr (.inr
          (mem_ran.mpr ⟨zfNat j'.val, heq' ▸ graph hyf (index_mem j')⟩)))).elim
      · intro i'
        refine Fin.lastCases (fun heq' ↦ ?_) (fun j' heq' ↦ ?_) j
        · simp only [g, Fin.snoc_last, Fin.snoc_castSucc] at heq'
          exact (hzNot (ZFSet.mem_union.mpr (.inr
            (mem_ran.mpr ⟨zfNat i'.val, heq'.symm ▸ graph hyf (index_mem i')⟩)))).elim
        · simp only [g, Fin.snoc_castSucc] at heq'
          exact hyd (zfNat i'.val) (index_mem i') (zfNat j'.val) (index_mem j') heq'
    · obtain ⟨i, rfl⟩ := index_cases hi; rw [tuple_apply] at hmem
      revert hmem
      refine Fin.lastCases ?_ ?_ i
      · intro hmem; simp only [g, Fin.snoc_last] at hmem
        exact hzNot (ZFSet.mem_union.mpr (.inl hmem))
      · intro i' hmem; simp only [g, Fin.snoc_castSucc] at hmem
        exact hya (zfNat i'.val) (index_mem i') hmem
    · intro j; rw [tuple_apply]; refine Fin.lastCases ?_ ?_ j
      · simpa [g] using hzB
      · intro i; simpa [g] using hyb i

private theorem takeLeft_mem_model {n k : ℕ} {r : ZFSet.{u}}
    (hrP : r ∈ (c.forest.power (n + k)).P) (hrK : r ∈ K) : takeLeft n r ∈ K := by
  have htl_mem : takeLeft n r ∈ (c.forest.power n).P :=
    c.forest.mem_power.mpr (takeLeft_isFunc (c.forest.mem_power.mp hrP))
  have hD : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ρ 0 ∈ ρ 1 ∧ ∀ i ∈ ρ 2, ∀ T ∈ ρ 4,
        ZFSet.pair i T ∈ ρ 0 ↔ ZFSet.pair i T ∈ ρ 3 := by pure_delta0
  obtain ⟨p, hpK, hpP, hpeq⟩ := hM.find hD [(c.forest.power n).P, zfNat n, r, c.J]
    (by simp [(hM.power_mem n).1, hM.omega_sub (zfNat_mem_omega n), hrK, hM.J_mem])
    (P := fun p ↦ p ∈ (c.forest.power n).P ∧ ∀ i ∈ zfNat n, apply p i = apply r i)
    (fun p _ ↦ by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]
      refine and_congr_right fun hp ↦ forall_congr' fun i ↦ imp_congr_right fun hi ↦ ?_
      have hpf := c.forest.mem_power.mp hp; have hrf := c.forest.mem_power.mp hrP
      have hi' : i ∈ zfNat (n + k) := by
        obtain ⟨j, rfl⟩ := index_cases hi; exact zfNat_mem_iff.mpr (by omega)
      constructor
      · intro h
        have h1 := (h _ (apply_mem_codomain hpf hi)).mp (graph hpf hi)
        exact (apply_eq_of_mem (isFunction_of_isFunc hrf) h1).symm
      · intro he T _
        exact ⟨fun h1 ↦ by
            have e1 := (apply_eq_of_mem (isFunction_of_isFunc hpf) h1).symm.trans he
            exact e1 ▸ graph hrf hi',
          fun h2 ↦ by
            have e2 := (apply_eq_of_mem (isFunction_of_isFunc hrf) h2).symm.trans he.symm
            exact e2 ▸ graph hpf hi⟩)
    ⟨takeLeft n r, hM.down (hM.member (hM.power_mem n).1) htl_mem, htl_mem,
      fun i hi ↦ by obtain ⟨j, rfl⟩ := index_cases hi; exact apply_takeLeft⟩
  have heq : p = takeLeft n r := by
    obtain ⟨f, _, rfl⟩ := tuple_cases (c.forest.mem_power.mp hpP)
    let g : Fin n → ZFSet.{u} := fun i ↦ apply r (zfNat i.val)
    have hfg : f = g := funext fun i ↦ by
      have := hpeq (zfNat i.val) (index_mem i); rwa [tuple_apply] at this
    subst hfg; rfl
  exact heq ▸ hpK

/-- The extension property at stage zero for `dropRightEmbed c n k`. -/
theorem extension {n k : ℕ} {x : ZFSet.{u}}
    (hxf : ZFSet.IsFunc (zfNat n) c.X x) (hxd : Distinct (zfNat n) x)
    (hxav : CaptureVertices.Avoids (zfNat n) x K)
    (b : (c.forest.power (n + k)).completion)
    (hcodeK : (c.forest.power (n + k)).openCode b.val ∈ K) :
    (∃ p ∈ tupleFilter c n x K,
        p ∈ (c.forest.power n).openCode
          (BooleanForcing.retract (dropRightEmbed c n k).values b.val)) ↔
    ∀ D ∈ V, D ⊆ c.X → IsCountableIn V D →
      ∃ y : ZFSet.{u}, ZFSet.IsFunc (zfNat k) c.X y ∧ Distinct (zfNat k) y ∧
        CaptureVertices.Avoids (zfNat k) y K ∧ CaptureVertices.Avoids (zfNat k) y (ran x) ∧
        CaptureVertices.Avoids (zfNat k) y D ∧
        ∃ r ∈ tupleFilter c (n + k) (concatTuple n k x y) K,
          r ∈ (c.forest.power (n + k)).openCode b.val := by
  let P := c.forest.power n; let Q := c.forest.power (n + k); let e := dropRightEmbed c n k
  have hGx := hM.vertex_generic n hxf hxd hxav
  have hsubIff {p r : ZFSet.{u}} (hp : p ∈ P.P) (hr : r ∈ Q.P) (i : ZFSet.{u})
      (hi : i ∈ zfNat n) :
      (∀ S ∈ c.J, ∀ T ∈ c.J, ZFSet.pair i S ∈ p → ZFSet.pair i T ∈ r → S ⊆ T) ↔
      apply p i ⊆ apply r i := by
    have hpf := c.forest.mem_power.mp hp; have hrf := c.forest.mem_power.mp hr
    have hi' : i ∈ zfNat (n + k) := by
      obtain ⟨j, rfl⟩ := index_cases hi; exact zfNat_mem_iff.mpr (by omega)
    exact ⟨fun h ↦ h _ (apply_mem_codomain hpf hi) _ (apply_mem_codomain hrf hi')
        (graph hpf hi) (graph hrf hi'),
      fun h _ _ _ _ h1 h2 ↦ by
        rwa [← apply_eq_of_mem (isFunction_of_isFunc hpf) h1,
             ← apply_eq_of_mem (isFunction_of_isFunc hrf) h2]⟩
  have hsubIffP {u q : ZFSet.{u}} (hu : u ∈ P.P) (hq : q ∈ P.P) (i : ZFSet.{u})
      (hi : i ∈ zfNat n) :
      (∀ S ∈ c.J, ∀ T ∈ c.J, ZFSet.pair i S ∈ u → ZFSet.pair i T ∈ q → S ⊆ T) ↔
      apply u i ⊆ apply q i := by
    have huf := c.forest.mem_power.mp hu; have hqf := c.forest.mem_power.mp hq
    exact ⟨fun h ↦ h _ (apply_mem_codomain huf hi) _ (apply_mem_codomain hqf hi)
        (graph huf hi) (graph hqf hi),
      fun h _ _ _ _ h1 h2 ↦ by
        rwa [← apply_eq_of_mem (isFunction_of_isFunc huf) h1,
             ← apply_eq_of_mem (isFunction_of_isFunc hqf) h2]⟩
  constructor
  · rintro ⟨p, hp, hpb⟩ D hDM hDX hDcnt
    obtain ⟨hPK, -, _⟩ := hM.power_mem n
    let code := Q.openCode b.val
    let E := ZFSet.sep (fun q ↦ (∃ r ∈ code, ∀ i ∈ zfNat n, apply q i ⊆ apply r i) ∨
      ∀ r ∈ code, ¬ (∃ u ∈ P.P, (∀ i ∈ zfNat n, apply u i ⊆ apply q i) ∧
        ∀ i ∈ zfNat n, apply u i ⊆ apply r i)) P.P
    have hEK : E ∈ K := by
      have hD0 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
          (∃ r ∈ ρ 1, ∀ i ∈ ρ 2, ∀ S ∈ ρ 4, ∀ T ∈ ρ 4,
            ZFSet.pair i S ∈ ρ 0 → ZFSet.pair i T ∈ r → S ⊆ T) ∨
          ∀ r ∈ ρ 1, ¬ ∃ u ∈ ρ 3,
            (∀ i ∈ ρ 2, ∀ S ∈ ρ 4, ∀ T ∈ ρ 4,
              ZFSet.pair i S ∈ u → ZFSet.pair i T ∈ ρ 0 → S ⊆ T) ∧
            (∀ i ∈ ρ 2, ∀ S ∈ ρ 4, ∀ T ∈ ρ 4,
              ZFSet.pair i S ∈ u → ZFSet.pair i T ∈ r → S ⊆ T) := by
        pure_delta0
      refine hM.sep hD0 [code, zfNat n, P.P, c.J]
        (by
          simp only [List.mem_cons, List.not_mem_nil, or_false]
          rintro _ (rfl | rfl | rfl | rfl)
          · exact hcodeK
          · exact hM.omega_sub (zfNat_mem_omega n)
          · exact hPK
          · exact hM.J_mem) hPK fun q hq ↦ by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ]
          refine or_congr (exists_congr fun r ↦ and_congr_right fun hr ↦
              forall_congr' fun i ↦ imp_congr_right fun hi ↦
                hsubIff hq (ForcingPoset.openCode_subset b.val hr) i hi)
            (forall_congr' fun r ↦ imp_congr_right fun hr ↦ not_congr
              (exists_congr fun u ↦ and_congr_right fun hu ↦ and_congr
                (forall_congr' fun i ↦ imp_congr_right fun hi ↦ hsubIffP hu hq i hi)
                (forall_congr' fun i ↦ imp_congr_right fun hi ↦
                  hsubIff hu (ForcingPoset.openCode_subset b.val hr) i hi)))
    have hED : P.IsDense E := fun q hq ↦ by
      by_cases hex : ∃ r ∈ code, ∃ u ∈ P.P,
          (∀ i ∈ zfNat n, apply u i ⊆ apply q i) ∧ (∀ i ∈ zfNat n, apply u i ⊆ apply r i)
      · obtain ⟨r, hr, u, hu, huq, hur⟩ := hex
        exact ⟨u, ZFSet.mem_sep.mpr ⟨hu, .inl ⟨r, hr, hur⟩⟩,
          c.forest.le_iff.mpr ⟨c.forest.mem_power.mp hu, c.forest.mem_power.mp hq, huq⟩⟩
      · exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inr fun r hr ⟨u, hu, huq, hur⟩ ↦
          hex ⟨r, hr, u, hu, huq, hur⟩⟩, P.le_refl q hq⟩
    obtain ⟨q, hq, hqE⟩ := hGx.meets_dense E hEK hED
    obtain ⟨w, hw, hwp, hwq⟩ := hGx.directed hp hq
    have hwb : w ∈ P.openCode (BooleanForcing.retract e.values b.val) :=
      (ForcingPoset.mem_openCode hw.1).mpr
        (RO.principal_le_iff.mp ((RO.principal_mono hwp).trans
          (RO.principal_le_iff.mpr ((ForcingPoset.mem_openCode hp.1).mp hpb))))
    rcases (ZFSet.mem_sep.mp hqE).2 with ⟨r₀, hr₀, hqr₀⟩ | hnone
    · have hD1 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
          ρ 0 ∈ ρ 1 ∧ ∀ i ∈ ρ 2, ∀ S ∈ ρ 4, ∀ T ∈ ρ 4,
            ZFSet.pair i S ∈ ρ 3 → ZFSet.pair i T ∈ ρ 0 → S ⊆ T := by pure_delta0
      obtain ⟨r, hrK, hrcode, hqr⟩ := hM.find hD1 [code, zfNat n, q, c.J]
        (by
          simp only [List.mem_cons, List.not_mem_nil, or_false]
          rintro _ (rfl | rfl | rfl | rfl)
          · exact hcodeK
          · exact hM.omega_sub (zfNat_mem_omega n)
          · exact hq.2.1
          · exact hM.J_mem)
        (P := fun r ↦ r ∈ code ∧ ∀ i ∈ zfNat n, apply q i ⊆ apply r i)
        (fun r _ ↦ by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ]
          exact and_congr_right fun hr ↦ forall_congr' fun i ↦ imp_congr_right fun hi ↦
            hsubIff hq.1 (ForcingPoset.openCode_subset b.val hr) i hi)
        ⟨r₀, hM.down (hM.member hcodeK) hr₀, hr₀, hqr₀⟩
      have hrQ : r ∈ Q.P := ForcingPoset.openCode_subset b.val hrcode
      have hrf := c.forest.mem_power.mp hrQ
      let S := (K ∩ c.X) ∪ ran x ∪ D
      have hKXM : K ∩ c.X ∈ V := inter_mem hM.internal c.mem_X
      have hKXcnt : IsCountableIn V (K ∩ c.X) :=
        isCountableIn_of_subset hKXM hM.internal (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hM.countable
      have hRxM : ran x ∈ V := ran_mem (func_mem (zfNat_mem_omega n) c.mem_X hxf)
      have hRxcnt : IsCountableIn V (ran x) :=
        countable_range (trans omega_mem (zfNat_mem_omega n)) (countable_index (zfNat_mem_omega n))
          (func_mem (zfNat_mem_omega n) c.mem_X hxf) hxf
      have hSM : S ∈ V := union_mem (union_mem hKXM hRxM) hDM
      have hScnt : IsCountableIn V S :=
        isCountableIn_union (union_mem hKXM hRxM) hDM
          (isCountableIn_union hKXM hRxM hKXcnt hRxcnt) hDcnt
      have hSX : S ⊆ c.X := fun _ h ↦ (ZFSet.mem_union.mp h).elim
        (fun h' ↦ (ZFSet.mem_union.mp h').elim (fun h'' ↦ (ZFSet.mem_inter.mp h'').2)
          (fun h'' ↦ let ⟨_, h'''⟩ := mem_ran.mp h''; (ZFSet.pair_mem_prod.mp (hxf.1 h''')).2))
        (fun h' ↦ hDX h')
      obtain ⟨y, hyf, hyd, hya, hyb⟩ := exists_fresh_tuple (c := c) k hSM hScnt hSX
        (fun j ↦ apply r (zfNat (n + j.val)))
        (fun j ↦ apply_mem_codomain hrf (zfNat_mem_iff.mpr (by omega)))
      have hOnL : On (zfNat n) x (takeLeft n r) := fun i hi ↦ by
        obtain ⟨i, rfl⟩ := index_cases hi; rw [apply_takeLeft]
        exact body_mono (hq.2.2 _ hi) (hqr _ hi)
      refine ⟨y, hyf, hyd,
        fun i hi hK ↦ hya i hi (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr
          (.inl (ZFSet.mem_inter.mpr ⟨hK, apply_mem_codomain hyf hi⟩))))),
        fun i hi hR ↦ hya i hi (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr hR)))),
        fun i hi hD ↦ hya i hi (ZFSet.mem_union.mpr (.inr hD)),
        r, ⟨hrQ, hrK, on_concatTuple_iff.mpr ⟨hOnL, hyb⟩⟩, hrcode⟩
    · have hcompat : e.values (RO.principal (P.cond w hw.1)) ⊓ b.val ≠ ⊥ := by
        rw [BooleanForcing.compatible_iff]
        have hle : RO.principal (P.cond w hw.1) ≤ BooleanForcing.retract e.values b.val :=
          RO.principal_le_iff.mpr ((ForcingPoset.mem_openCode hw.1).mp hwb)
        intro hbot; exact RO.principal_ne_bot (P.cond w hw.1) (by
          rwa [inf_eq_left.mpr hle] at hbot)
      have hpw_q : padRight n k w ∈ Q.P :=
        c.forest.mem_power.mpr (padRight_isFunc (c.forest.mem_power.mp hw.1))
      have heval : e.values (RO.principal (P.cond w hw.1)) =
          RO.principal (Q.cond (padRight n k w) hpw_q) := by
        rw [e.values_cond hw.1]
        exact congrArg RO.principal (Subtype.ext (dropRightEmbed_apply c n k hw.1))
      rw [heval] at hcompat
      obtain ⟨s, hs⟩ := RO.ne_bot_iff.mp hcompat
      have hne : RO.principal (Q.cond (padRight n k w) hpw_q) ⊓
          RO.principal s ≠ ⊥ := fun hb ↦
        RO.principal_ne_bot s (bot_unique (le_inf (RO.principal_le_iff.mpr hs.1) le_rfl
          |>.trans hb.le))
      obtain ⟨t, ht1, ht2⟩ := RO.inf_principal_ne_bot.mp hne
      have hsQ : (OrderDual.ofDual t).val ∈ Q.P := (OrderDual.ofDual t).property
      have hsb : (OrderDual.ofDual t).val ∈ code :=
        (ForcingPoset.mem_openCode hsQ).mpr
          (RO.principal_le_iff.mp ((RO.principal_mono ht2).trans (RO.principal_le_iff.mpr hs.2)))
      have htl := c.forest.mem_power.mpr (takeLeft_isFunc (c.forest.mem_power.mp hsQ))
      refine (hnone _ hsb ⟨takeLeft n (OrderDual.ofDual t).val, htl, fun i hi ↦ ?_,
        fun i hi ↦ ?_⟩).elim
      · obtain ⟨i, rfl⟩ := index_cases hi; rw [apply_takeLeft]
        have h1 := (c.forest.le_iff.mp ht1).2.2 (zfNat i.val) (zfNat_mem_iff.mpr (by omega))
        change apply (OrderDual.ofDual t).val (zfNat i.val) ⊆
          apply (padRight n k w) (zfNat i.val) at h1
        rw [apply_padRight_lt (i := ⟨i.val, by omega⟩) i.isLt] at h1
        exact fun _ hz ↦ (c.forest.le_iff.mp hwq).2.2 _ hi (h1 hz)
      · obtain ⟨i, rfl⟩ := index_cases hi; rw [apply_takeLeft]
  · intro h
    obtain ⟨y, -, -, -, -, -, r, hr, hrb⟩ := h ∅ (empty_mem V) (ZFSet.empty_subset _)
      isCountableIn_empty
    have htl_mem : takeLeft n r ∈ (c.forest.power n).P :=
      c.forest.mem_power.mpr (takeLeft_isFunc (c.forest.mem_power.mp hr.1))
    have htl_K : takeLeft n r ∈ K := hM.takeLeft_mem_model hr.1 hr.2.1
    refine ⟨takeLeft n r, ⟨htl_mem, htl_K, (on_concatTuple_iff.mp hr.2.2).1⟩, ?_⟩
    rw [ForcingPoset.mem_openCode htl_mem]
    refine RO.principal_le_iff.mp ?_
    calc RO.principal (P.cond (takeLeft n r) htl_mem)
        = BooleanForcing.retract e.values (RO.principal (Q.cond r hr.1)) :=
          (retract_principal_dropRight c n k hr.1).symm
      _ ≤ BooleanForcing.retract e.values b.val :=
          BooleanForcing.retract_mono e.values
            (RO.principal_le_iff.mpr ((ForcingPoset.mem_openCode hr.1).mp hrb))

end StageZeroModel

/-- Re-export of the Sacks/slalom property for `c.forest.power l`. -/
theorem stageZero_slalom (c : Construction V) (l : ℕ) {G : Set ZFSet.{u}}
    (hG : IsGeneric (c.forest.power l) G) :
    PartitionForcing.Slalom V (genericExtension V (c.forest.power l).P G) :=
  c.slalom hG

end TopologyByExample.Forcing.GuidedIter
