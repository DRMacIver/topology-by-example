/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.JournalFollowUps
public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.OpenProblems.Resolved.SpreadPowers
import TopologyByExample.OpenProblems.Resolved.CompactHereditaryCardinals
import TopologyByExample.OpenProblems.Resolved.MultiCatLayer067

/-!
# Separability of closed subspaces of function spaces under the Proper Forcing Axiom

Under the Proper Forcing Axiom regular spaces of countable spread are hereditarily Lindelöf, by a
theorem of Todorčević. It follows that if `C_p(X)`, or only `C_p(X, [0, 1])`, has countable spread,
then all finite powers of `X` and of all iterated function spaces over `X` are both hereditarily
separable and hereditarily Lindelöf. This answers a number of questions of Tkachuk about spaces
all of whose closed subspaces are separable, and about squares of function spaces of countable
spread or countable hereditary Lindelöf degree. The answers are positive, and therefore none of the
statements can be refuted in ZFC if there is a model with a supercompact cardinal.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.ClosedSeparablePFA

open TopologyByExample.SetTheory SpreadPowers TkachukCpOpenProblems

section General

variable {Z Z' : Type*} [TopologicalSpace Z] [TopologicalSpace Z']

private theorem separable_image [HereditarilySeparableSpace Z] {f : Z → Z'} (hf : Continuous f)
    (hs : Function.Surjective f) : HereditarilySeparableSpace Z' := by
  refine ⟨fun S ↦ ?_⟩
  have := HereditarilySeparableSpace.out (f ⁻¹' S)
  let g : f ⁻¹' S → S := fun z ↦ ⟨f z, z.property⟩
  have hg : Function.Surjective g := by
    rintro ⟨y, hy⟩
    obtain ⟨z, rfl⟩ := hs y
    exact ⟨⟨z, hy⟩, rfl⟩
  exact hg.denseRange.separableSpace ((hf.comp continuous_subtypeVal).subtype_mk _)

private theorem lindelof_image [HereditarilyLindelofSpace Z] {f : Z → Z'} (hf : Continuous f)
    (hs : Function.Surjective f) : HereditarilyLindelofSpace Z' :=
  hereditarilyLindelof_of_cover (ι := Unit) (A := fun _ ↦ Z) (fun _ ↦ f) (fun _ ↦ hf) fun z ↦
    ⟨(), hs z⟩

private theorem lindelof_embedding [HereditarilyLindelofSpace Z'] {f : Z → Z'}
    (hf : IsEmbedding f) : HereditarilyLindelofSpace Z :=
  ⟨fun _ _ ↦ hf.isLindelof_iff.2 (HereditarilyLindelofSpace.isLindelof _)⟩

/-- If all closed subspaces are separable, then the spread is countable. -/
private theorem spread_of_separable [T1Space Z] (h : ∀ F : Set Z, IsClosed F → SeparableSpace F) :
    CountableSpread Z := by
  refine ⟨fun s hs ↦ ?_⟩
  rw [isDiscrete_iff_forall_mem_exists_isOpen] at hs
  have := h _ (isClosed_closure (s := s))
  obtain ⟨D, hD, hDd⟩ := exists_countable_dense (closure s)
  refine (hD.image Subtype.val).mono fun x hx ↦ ?_
  obtain ⟨U, hU, hUs⟩ := hs x hx
  have hxU : x ∈ U := (hUs ▸ mem_singleton x : x ∈ U ∩ s).1
  obtain ⟨y, hyD, hyU⟩ := hDd.exists_mem_open (hU.preimage continuous_subtypeVal)
    ⟨⟨x, subset_closure hx⟩, hxU⟩
  have h1 : y.val ∈ closure (U ∩ s) := hU.inter_closure ⟨hyU, y.property⟩
  rw [hUs, closure_singleton] at h1
  exact ⟨y, hyD, h1⟩

end General

variable {X : Type} [TopologicalSpace X]

private instance : T35Space (CpSpace X) := inferInstanceAs (T35Space {f : X → ℝ // Continuous f})

private instance : RegularSpace (LpSpace X) := inferInstanceAs (RegularSpace (Subtype _))

/-- All finite powers are hereditarily Lindelöf. -/
@[expose] def Powers (X : Type) [TopologicalSpace X] : Prop :=
  ∀ n, HereditarilyLindelofSpace (Fin n → X)

private theorem Powers.self (h : Powers X) : HereditarilyLindelofSpace X :=
  have := h 1
  lindelof_image (f := fun T : Fin 1 → X ↦ T 0) (continuous_apply 0) fun x ↦ ⟨fun _ ↦ x, rfl⟩

private theorem Powers.square (h : Powers X) : HereditarilyLindelofSpace (X × X) :=
  have := h 2
  lindelof_image (f := fun T : Fin 2 → X ↦ (T 0, T 1))
    ((continuous_apply 0).prodMk (continuous_apply 1)) fun x ↦ ⟨![x.1, x.2], rfl⟩

private theorem Powers.subspace (h : Powers X) (Y : Set X) : Powers Y := fun n ↦
  have := h n
  lindelof_embedding (f := fun (T : Fin n → Y) i ↦ (T i : X)) (.piMap fun _ ↦ .subtypeVal)

private theorem Powers.separable_power (h : Powers X) :
    HereditarilySeparableSpace (ℕ → CpSpace X) := hereditarilySeparable_power h

/-- If the finite powers of `X` are hereditarily Lindelöf, then `C_p(X)` is hereditarily
separable. -/
theorem Powers.separable (h : Powers X) : HereditarilySeparableSpace (CpSpace X) :=
  have := h.separable_power
  separable_image (f := fun g : ℕ → CpSpace X ↦ g 0) (continuous_apply 0) fun f ↦ ⟨fun _ ↦ f, rfl⟩

private theorem Powers.separable_square (h : Powers X) :
    HereditarilySeparableSpace (CpSpace X × CpSpace X) :=
  have := h.separable_power
  separable_image (f := fun g : ℕ → CpSpace X ↦ (g 0, g 1))
    ((continuous_apply 0).prodMk (continuous_apply 1))
    fun f ↦ ⟨fun n ↦ if n = 0 then f.1 else f.2, rfl⟩

/-- Under the Proper Forcing Axiom the property passes from `X` to `C_p(X)`. -/
theorem Powers.cp (hPFA : PFA) (h : Powers X) : Powers (CpSpace X) := fun n ↦ by
  have := h.separable_power
  have : HereditarilySeparableSpace (Fin n → CpSpace X) :=
    separable_image (f := fun (g : ℕ → CpSpace X) (i : Fin n) ↦ g i)
      (continuous_pi fun i ↦ continuous_apply _) fun T ↦
      ⟨fun k ↦ if h : k < n then T ⟨k, h⟩ else ⟨fun _ ↦ 0, continuous_const⟩, by
        funext i
        simp⟩
  have := countableSpread_of_hereditarilySeparable (X := Fin n → CpSpace X)
  exact NoS.pfa_regular hPFA

private theorem powers_of_cp [T35Space X] (hPFA : PFA) [h : CountableSpread (CpSpace X)] :
    Powers X :=
  have : CountableSpread {f : X → ℝ // Continuous f} := h
  powers_of_funSpread hPFA .of_countableSpread_cp

private theorem powers_of_separable [T35Space X] (hPFA : PFA)
    (h : ∀ F : Set (CpSpace X), IsClosed F → SeparableSpace F) : Powers X :=
  have := spread_of_separable h
  powers_of_cp hPFA

/-- **TBE-OP-1096**, positive answer under the Proper Forcing Axiom. -/
theorem op1096 (hPFA : PFA) : CpClosedSeparableImpliesHereditarilySeparable := fun _ _ _ h ↦
  (powers_of_separable hPFA h).separable

/-- **TBE-OP-2301**, positive answer under the Proper Forcing Axiom. -/
theorem op2301 (hPFA : PFA) : CpClosedSubspacesSeparableSquare := fun _ _ _ h G _ ↦
  (powers_of_separable hPFA h).separable_square.out G

/-- **TBE-OP-3537**, positive answer under the Proper Forcing Axiom. -/
theorem op3537 (hPFA : PFA) : CpSquareClosedSeparableImpliesOmegaPowerClosedSeparable :=
  fun X _ _ h H _ ↦ by
    have := spread_of_separable h
    have : CountableSpread (CpSpace X) :=
      countableSpread_of_embedding (Y := CpSpace X × CpSpace X) (f := fun f ↦ (f, f))
        (.of_leftInverse (f := Prod.fst) (fun _ ↦ rfl) continuous_fst
          (continuous_id.prodMk continuous_id))
    exact (powers_of_cp (X := X) hPFA).separable_power.out H

/-- **TBE-OP-3543**, positive answer under the Proper Forcing Axiom. -/
theorem op3543 (hPFA : PFA) : CpUnitIntervalClosedSeparableImpliesCpClosedSeparable :=
  fun X _ _ h G _ ↦ by
    have : CountableSpread (CpSpaceI X) := spread_of_separable h
    have h1 : Powers X := powers_of_funSpread hPFA .of_countableSpread
    exact h1.separable.out G

/-- **TBE-OP-3198**, positive answer under the Proper Forcing Axiom. -/
theorem op3198 (hPFA : PFA) : CpClosedSeparableHereditaryToSubspaces := fun _ _ Y _ h G _ ↦
  ((powers_of_separable hPFA h).subspace Y).separable.out G

/-- If the finite powers of `X` are hereditarily Lindelöf, then so is `C_p(C_p(X))`. -/
theorem Powers.cpcp (hPFA : PFA) (h : Powers X) :
    HereditarilyLindelofSpace (CpSpace (CpSpace X)) :=
  ((h.cp hPFA).cp hPFA).self

/-- **TBE-OP-3199**, positive answer under the Proper Forcing Axiom. -/
theorem op3199 (hPFA : PFA) : CpClosedSeparableImpliesLpPerfectlyNormal := fun X _ _ h ↦ by
  have : HereditarilyLindelofSpace (CpSpace (CpSpace X)) := (powers_of_separable hPFA h).cpcp hPFA
  have : HereditarilyLindelofSpace (LpSpace X) := lindelof_embedding .subtypeVal
  exact perfectlyNormalSpace

/-- **TBE-OP-3544**, positive answer under the Proper Forcing Axiom. -/
theorem op3544 (hPFA : PFA) : OmegaPowerClosedSeparableImpliesCpCpClosedSeparable :=
  fun X _ _ h G _ ↦ by
    have := spread_of_separable h
    have h1 : Powers X := fun n ↦ by
      rcases isEmpty_or_nonempty X with hX | ⟨⟨x₀⟩⟩
      · have : Subsingleton (Fin n → X) := ⟨fun f g ↦ funext fun i ↦ (hX.false (f i)).elim⟩
        exact ⟨fun S _ ↦ S.toFinite.countable.isLindelof⟩
      · have : CountableSpread (Fin n → X) := countableSpread_of_embedding (Y := ℕ → X)
          (f := fun T k ↦ if h : k < n then T ⟨k, h⟩ else x₀)
          (.of_leftInverse (f := fun (g : ℕ → X) (i : Fin n) ↦ g i) (fun T ↦ by funext i; simp)
            (continuous_pi fun i ↦ continuous_apply _)
            (continuous_pi fun k ↦ by
              by_cases h : k < n
              · simp only [h, dite_true]
                exact continuous_apply _
              · simp only [h, dite_false]
                exact continuous_const))
        exact NoS.pfa_regular hPFA
    exact (h1.cp hPFA).separable.out G

/-- **TBE-OP-11242**, positive answer under the Proper Forcing Axiom. -/
theorem op11242 (hPFA : PFA) : JournalFollowUps.CpSquareCountableHereditarilyLindelof :=
  fun X _ _ _ h ↦ by
    have := Solutions.CompactHereditaryCardinals.topHereditaryLindelof_le_aleph0_iff.1 h
    have := countableSpread_of_hereditarilyLindelof (X := CpSpace X)
    exact Solutions.CompactHereditaryCardinals.topHereditaryLindelof_le_aleph0_iff.2
      ((powers_of_cp hPFA).cp hPFA).square

/-- **TBE-OP-11243**, positive answer under the Proper Forcing Axiom. -/
theorem op11243 (hPFA : PFA) : JournalFollowUps.CpSquareCountableSpread := fun X _ _ _ h ↦ by
  have : CountableSpread (CpSpace X) :=
    ⟨fun s hs ↦ Solutions.TbeOp0179.countable_of_isDiscrete h hs⟩
  have := ((powers_of_cp (X := X) hPFA).cp hPFA).square
  have := countableSpread_of_hereditarilyLindelof (X := CpSpace X × CpSpace X)
  refine csSup_le' ?_
  rintro _ ⟨D, hD, rfl⟩
  exact Cardinal.mk_le_aleph0_iff.2 (countable_coe_iff.2 (CountableSpread.out D hD))

end TopologyByExample.OpenProblems.Resolved.ClosedSeparablePFA
