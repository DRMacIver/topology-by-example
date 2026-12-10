/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3948.Construction

/-!
# Neither division jointly continuous

van Douwen's question (Pearl (ed.), *Problems from Topology Proceedings*, Topology Atlas 2003,
Contributed Problems L5(2)) may also be read as asking that *neither* division be jointly
continuous. The quasigroup `G` of the construction file has a jointly continuous right division,
so we pass to the product of `G` with its opposite quasigroup (where `x ∘ y = y * x`). On the
product all operations act componentwise; in the opposite quasigroup the two divisions trade
places, so each division of the product has a component that restricts to the left division of
`G` along an embedded slice, and neither is jointly continuous.

The construction was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on
this problem, and checked by the agents and by Lean. Not claimed as new. Not checked by a
human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3948

/-- The multiplication of `G` times its opposite quasigroup. -/
noncomputable def mul₂ (p q : G × G) : G × G := (mul p.1 q.1, mul q.2 p.2)

/-- The left division of `G` times its opposite quasigroup. -/
noncomputable def ldiv₂ (p q : G × G) : G × G := (ldiv p.1 q.1, rdiv q.2 p.2)

/-- The right division of `G` times its opposite quasigroup. -/
noncomputable def rdiv₂ (p q : G × G) : G × G := (rdiv p.1 q.1, ldiv q.2 p.2)

/-- There is a Hausdorff quasigroup with jointly continuous multiplication and separately
continuous divisions, neither of which is jointly continuous. -/
theorem neither_div_jointly_continuous :
    ∃ (G : Type) (_ : TopologicalSpace G) (mul ldiv rdiv : G → G → G),
      T2Space G ∧
      Continuous (fun p : G × G => mul p.1 p.2) ∧
      (∀ a, Continuous (fun b => ldiv a b) ∧ Continuous (fun b => ldiv b a)) ∧
      (∀ a, Continuous (fun b => rdiv a b) ∧ Continuous (fun b => rdiv b a)) ∧
      (∀ a b, mul (rdiv a b) b = a ∧ ∀ x, mul x b = a → x = rdiv a b) ∧
      (∀ a b, mul b (ldiv b a) = a ∧ ∀ x, mul b x = a → x = ldiv b a) ∧
      ¬ Continuous (fun p : G × G => ldiv p.1 p.2) ∧
      ¬ Continuous (fun p : G × G => rdiv p.1 p.2) := by
  have hr : ∀ a : G, Continuous (fun b => rdiv a b) :=
    fun a => continuous_rdiv.comp (Continuous.prodMk_right a)
  have hl : ∀ a : G, Continuous (fun b => rdiv b a) :=
    fun a => continuous_rdiv.comp (Continuous.prodMk_left a)
  refine ⟨G × G, inferInstance, mul₂, ldiv₂, rdiv₂, inferInstance, ?_, fun a => ⟨?_, ?_⟩,
    fun a => ⟨?_, ?_⟩, fun a b => ⟨?_, fun x h => ?_⟩, fun a b => ⟨?_, fun x h => ?_⟩, ?_, ?_⟩
  · exact (continuous_mul'.comp (by fun_prop :
        Continuous fun p : (G × G) × (G × G) => (p.1.1, p.2.1))).prodMk
      (continuous_mul'.comp (by fun_prop :
        Continuous fun p : (G × G) × (G × G) => (p.2.2, p.1.2)))
  · exact ((continuous_ldiv_right a.1).comp continuous_fst).prodMk
      ((hl a.2).comp continuous_snd)
  · exact ((continuous_ldiv_left a.1).comp continuous_fst).prodMk
      ((hr a.2).comp continuous_snd)
  · exact ((hr a.1).comp continuous_fst).prodMk ((continuous_ldiv_left a.2).comp continuous_snd)
  · exact ((hl a.1).comp continuous_fst).prodMk ((continuous_ldiv_right a.2).comp continuous_snd)
  · simp only [mul₂, rdiv₂, mul_rdiv, mul_ldiv]
  · subst h
    exact Prod.ext (eq_rdiv_of_mul_eq rfl) (eq_ldiv_of_mul_eq rfl)
  · simp only [mul₂, ldiv₂, mul_rdiv, mul_ldiv]
  · subst h
    exact Prod.ext (eq_ldiv_of_mul_eq rfl) (eq_rdiv_of_mul_eq rfl)
  · intro hc
    obtain ⟨z⟩ : Nonempty G := inferInstance
    exact not_continuous_ldiv (continuous_fst.comp (hc.comp
      (by fun_prop : Continuous fun p : G × G => (((p.1, z) : G × G), ((p.2, z) : G × G)))))
  · intro hc
    obtain ⟨z⟩ : Nonempty G := inferInstance
    exact not_continuous_ldiv (continuous_snd.comp (hc.comp
      (by fun_prop : Continuous fun p : G × G => (((z, p.2) : G × G), ((z, p.1) : G × G)))))

end TopologyByExample.OpenProblems.Solutions.TbeOp3948
