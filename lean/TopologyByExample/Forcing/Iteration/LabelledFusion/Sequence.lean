/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.PPoint.LimitFollow
import TopologyByExample.Forcing.PPoint.LimitPairs

/-!
# Internal sequences of labelled master conditions

Along a cofinal sequence of stages in the submodel, a definable transition
chooses successive master conditions and their labels in the ground. The
invariant ensuring each step is possible can be verified externally. The
union of the chosen conditions is then a condition of the full iteration.

The states can be pairs of label relations, as in the general refinement
rules, or single label relations, as in the P-point and hitting arguments.

The stage sequence and the original fusion arguments were written by Claude
(Anthropic's AI model) and Codex (OpenAI's AI model) working under the direction
of David R. MacIver. The common construction was written by Codex (OpenAI's AI
model) working under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PPointLimit PPointLimit.Setup

variable {M : CTM.{u}} {κ β k w θ N : ZFSet.{u}} {S : CSIterSpec M κ} {hβ : β ∈ insert κ κ}

/-- The sequence `w` in the model gives an increasing sequence of stages below `β` which belong to
the countable elementary submodel `N` and are cofinal in `N ∩ β`. -/
structure StageSequence (S : CSIterSpec M κ) {β : ZFSet.{u}} (hβ : β ∈ insert κ κ)
    (θ N w : ZFSet.{u}) : Prop where
  model : Model M.carrier θ N
  mem : w ∈ M.carrier
  func : ZFSet.IsFunc ZFSet.omega (N ∩ β) w
  inc : ∀ i : ℕ, stage w i ∈ stage w (i + 1)
  cof : ∀ γ ∈ N, γ ∈ β → ∃ i : ℕ, γ ∈ stage w i

namespace StageSequence

/-- For each stage in the submodel below a limit ordinal there is a sequence which starts with this
stage. -/
theorem exists_start (S : CSIterSpec M κ) (hβ : β ∈ insert κ κ) (hm : Model M.carrier θ N)
    (hlim : ∀ γ ∈ β, insert γ γ ∈ β) (hkβ : k ∈ β) (hkN : k ∈ N) :
    ∃ w, StageSequence S hβ θ N w ∧ stage w 0 = k := by
  obtain ⟨w, hw, hwf, h0, hi, hc⟩ := csIter_limit_cofinal_seq hm.mem hm.regular hm.omega hm.elem
    (csIter_mem_M S hβ) (csIter_isOrdinal S hβ) hlim hkβ hkN
  exact ⟨w, ⟨hm, hw, hwf, hi, hc⟩, h0⟩

variable (W : StageSequence S hβ θ N w)

include W

/-- The stages belong to the submodel and lie below `β`. -/
theorem info (i : ℕ) : stage w i ∈ N ∧ stage w i ∈ β :=
  ZFSet.mem_inter.mp (apply_mem_codomain W.func (zfNat_mem_omega i))

/-- The stages are stages of the iteration. -/
theorem index (i : ℕ) : stage w i ∈ insert κ κ :=
  ZFSet.mem_insert_of_mem κ (csIter_subset_kappa S hβ (W.info i).2)

/-- The stages are contained in `β`. -/
theorem sub (i : ℕ) : stage w i ⊆ β :=
  (csIter_isOrdinal S hβ).isTransitive _ (W.info i).2

/-- The stages increase. -/
theorem grow (i : ℕ) : stage w i ⊆ stage w (i + 1) :=
  ((csIter_isOrdinal S hβ).mem (W.info (i + 1)).2).isTransitive _ (W.inc i)

/-- The first stage is contained in all of them. -/
theorem first_subset (i : ℕ) : stage w 0 ⊆ stage w i := by
  induction i with
  | zero => exact fun _ h ↦ h
  | succ i ih => exact ih.trans (W.grow i)

/-- The sequence contains the pairs of numbers and stages. -/
theorem entry (i : ℕ) : ZFSet.pair (zfNat i) (stage w i) ∈ w :=
  pair_apply_mem (isFunction_of_isFunc W.func) ((dom_eq_of_isFunc W.func).symm ▸ zfNat_mem_omega i)

/-- Forget the coding of the stages to obtain the sequence used for following labels. -/
theorem prefixes : PrefixSequence S hβ θ N w :=
  ⟨W.model, W.index, W.sub, W.grow, W.cof⟩

variable {A q₀ z₀ : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- Fuse successive masters with states in an arbitrary ground set `A`.
The transition `R` is definable. The invariant `I` only has to hold at the
start and after each transition and suffice for the next transition. -/
theorem fusion (I : ℕ → ZFSet.{u} → ZFSet.{u} → Prop)
    (hA : A ∈ M.carrier) (hz₀ : z₀ ∈ A)
    (hg : IsNGenericIn M.carrier (P S (W.index 0)) N q₀) (hI : I 0 q₀ z₀)
    (hd : DefinablePred M.carrier (fun ρ ↦ R (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)))
    (step : ∀ i {q z}, IsNGenericIn M.carrier (P S (W.index i)) N q → z ∈ A → I i q z →
      ∃ q' ∈ (P S hβ).P, ∃ z' ∈ A, R (zfNat i) q z q' z')
    (unpack : ∀ i {q z q' z'}, R (zfNat i) q z q' z' → restrict q' (stage w i) = q ∧
      IsNGenericIn M.carrier (P S (W.index (i + 1))) N q' ∧ I (i + 1) q' z') :
    ∃ r, ∃ q z : ℕ → ZFSet.{u}, r ∈ (P S hβ).P ∧ (∀ i, restrict r (stage w i) = q i) ∧
      q 0 = q₀ ∧ z 0 = z₀ ∧ (∀ i, z i ∈ A) ∧
      (∀ i, IsNGenericIn M.carrier (P S (W.index i)) N (q i) ∧ I i (q i) (z i)) ∧
      ∀ i, R (zfNat i) (q i) (z i) (q (i + 1)) (z (i + 1)) := by
  have hx := ((prefix_iff (S := S) (hβ := hβ) (W.index 0) (W.sub 0)).mp hg.1).1
  obtain ⟨f, hf, hF, q, z, rfl, rfl, he, hs⟩ :=
    partial_sequence (P S hβ).P_mem hA hx hz₀ (R := R) hd
  have hz (i : ℕ) : z i ∈ A := by
    have h := apply_mem_codomain hF (zfNat_mem_omega i)
    rw [he] at h
    exact (ZFSet.pair_mem_prod.mp h).2
  have hv (i : ℕ) : IsNGenericIn M.carrier (P S (W.index i)) N (q i) ∧ I i (q i) (z i) := by
    induction i with
    | zero => exact ⟨hg, hI⟩
    | succ i ih => exact (unpack i (hs i (step i ih.1 (hz i) ih.2))).2
  have hr (i : ℕ) := hs i (step i (hv i).1 (hz i) (hv i).2)
  -- The union lemma uses one common bound on the stages and the auxiliary states.
  have hw : ZFSet.IsFunc ZFSet.omega ((N ∪ A) ∩ β) w := by
    apply isFunc_mono W.func
    intro k hk
    obtain ⟨hN, hβ⟩ := ZFSet.mem_inter.mp hk
    exact ZFSet.mem_inter.mpr ⟨ZFSet.mem_union.mpr (.inl hN), hβ⟩
  have hf' : ZFSet.IsFunc ZFSet.omega (ZFSet.prod (P S hβ).P (N ∪ A)) f := by
    apply isFunc_mono hF
    intro a ha
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp ha
    exact ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.mem_union.mpr (.inr hy)⟩
  obtain ⟨r, hrP, hres, -⟩ := csIter_limit_union_of_seq S hβ (union_mem W.model.elem.1 hA)
    hf hw W.inc hf' q z he (fun i ↦ (hv i).1.1) (fun i ↦ ZFSet.mem_union.mpr (.inr (hz i)))
    fun i ↦ (unpack i (hr i)).1
  exact ⟨r, q, z, hrP, hres, rfl, rfl, hz, hv, hr⟩

/-- Fuse ordinary label relations, keeping an invariant on each prefix
and the task recorded on its successor. The labels of the result can be
followed with `PPointLimit.Labelled`. -/
theorem labelled_fusion {D B p : ZFSet.{u}}
    (Guard : ℕ → ZFSet.{u} → ZFSet.{u} → Prop) (Record : ℕ → ZFSet.{u} → Prop)
    (hz₀ : z₀ ∈ Pool S hβ) (hg : IsNGenericIn M.carrier (P S (W.index 0)) N q₀)
    (hG : Guard 0 q₀ z₀) (hv : Valid (P S hβ) D B N p (stage w 0) (zfNat 0) q₀ z₀)
    (hd : DefinablePred M.carrier (fun ρ ↦ R (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)))
    (step : ∀ i {q F}, IsNGenericIn M.carrier (P S (W.index i)) N q → Guard i q F →
      F ∈ Pool S hβ → Valid (P S hβ) D B N p (stage w i) (zfNat i) q F →
      ∃ q' ∈ (P S hβ).P, ∃ F' ∈ Pool S hβ, R (zfNat i) q F q' F')
    (unpack : ∀ i {q F q' F'}, R (zfNat i) q F q' F' → restrict q' (stage w i) = q ∧
      IsNGenericIn M.carrier (P S (W.index (i + 1))) N q' ∧ Guard (i + 1) q' F' ∧
      Valid (P S hβ) D B N p (stage w (i + 1)) (zfNat (i + 1)) q' F' ∧
      Progress (P S hβ) (stage w i) (stage w (i + 1)) q F q' F' ∧ Record i F') :
    ∃ r q F, Labelled W.prefixes D B p r q F ∧ q 0 = q₀ ∧ F 0 = z₀ ∧
      (∀ i, Guard i (q i) (F i)) ∧ ∀ i, Record i (F (i + 1)) := by
  let I (i : ℕ) (q F : ZFSet.{u}) :=
    Guard i q F ∧ Valid (P S hβ) D B N p (stage w i) (zfNat i) q F
  obtain ⟨r, q, F, hr, hres, hq₀, hF₀, hf, hi, hs⟩ :=
    W.fusion (R := R) I (pool_mem S hβ) hz₀ hg ⟨hG, hv⟩ hd
      (fun i {_ _} hq hf h ↦ step i hq h.1 hf h.2) fun i {_ _ _ _} h ↦ by
        obtain ⟨he, hq, hg, hv, -⟩ := unpack i h
        exact ⟨he, hq, hg, hv⟩
  have ht (i : ℕ) := (unpack i (hs i)).2.2.2.2
  exact ⟨r, q, F, ⟨hr, hres, fun i ↦ M.model.trans (pool_mem S hβ) (hf i),
    fun i ↦ (hi i).2.2, fun i ↦ (ht i).1⟩, hq₀, hF₀, fun i ↦ (hi i).2.1, fun i ↦ (ht i).2⟩

end StageSequence

end TopologyByExample.Forcing.RandomGuess
