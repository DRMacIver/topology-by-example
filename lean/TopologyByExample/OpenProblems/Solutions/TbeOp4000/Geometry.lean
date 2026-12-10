/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp4000.BarrierTopology
public import TopologyByExample.OpenProblems.Solutions.TbeOp4000.Theta

/-!
# A plane with countably many points removed

An injective continuous map of a co-countable planar subspace into the plane is an embedding.
Around each point choose arbitrarily small circles missing the deleted set. A path across the
image of such a circle, together with a double wheel, would almost embed the complete graph
on five vertices into the plane.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public noncomputable section

open Set Metric Function Topology Complex
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4000

private theorem disjoint_mapped_paths {S A B : Set ℂ} {f : ℂ → ℂ} (hi : InjOn f S)
    (ha : A ⊆ S) (hb : B ⊆ S) (hd : Disjoint A B)
    {a b c d : ℂ} (e : JoinedIn (f '' A) a b) (g : JoinedIn (f '' B) c d) :
    Disjoint (range e.somePath) (range g.somePath) := by
  apply disjoint_left.mpr
  rintro _ ⟨s, rfl⟩ ⟨t, ht⟩
  obtain ⟨z, hz, he⟩ := e.somePath_mem s
  obtain ⟨w, hw, hg⟩ := g.somePath_mem t
  have eq := hi (ha hz) (hb hw) (he.trans (ht.symm.trans hg.symm))
  exact disjoint_left.mp hd hz (eq ▸ hw)

private theorem circle_barrier {S : Set ℂ} (hS : Sᶜ.Countable) {f : ℂ → ℂ}
    (hf : ContinuousOn f S) (hi : InjOn f S) {x y : ℂ} (hx : x ∈ S) (hy : y ∈ S)
    {r : ℝ} (hr : 0 < r) (hC : sphere x r ⊆ S) (hxy : r < dist y x) :
    ¬ JoinedIn (f '' sphere x r)ᶜ (f x) (f y) := by
  intro short
  obtain ⟨m, hm, hmark, inner, outer, arc⟩ := wheel_paths hS hx hy hr hxy
  let A (i : Fin 3) := (ball x r ∪ {m i}) ∩ S
  let B (i : Fin 3) := ({z : ℂ | r < dist z x} ∪ {m i}) ∩ S
  let C (i : Fin 3) := sphere x r \ {m i}
  have hci (i : Fin 3) : C i ⊆ S := fun _ hz => hC hz.1
  have hmS (i : Fin 3) := hC (hmark i)
  have hmD (i : Fin 3) : dist (m i) x = r := hmark i
  have a (i : Fin 3) : JoinedIn (f '' A i) (f x) (f (m i)) :=
    (inner i).map (hf.mono inter_subset_right)
  have b (i : Fin 3) : JoinedIn (f '' B i) (f y) (f (m i)) :=
    (outer i).map (hf.mono inter_subset_right)
  have c (i : Fin 3) : JoinedIn (f '' C i) (f (m (i + 1))) (f (m (i + 2))) :=
    (arc (i + 1) (i + 2) i (by omega) (by omega)).map (hf.mono (hci i))
  refine theta_obstruction (f ∘ m) ?_ ?_ ?_ ?_ short.somePath (fun i => (a i).somePath)
    (fun i => (b i).somePath) (fun i => (c i).somePath) ?_ ?_ ?_ ?_
  · exact fun h => (dist_pos.mp (hr.trans hxy)).symm (hi hx hy h)
  · intro i h
    have e := hi hx (hmS i) h
    exact hr.ne (by simpa [← e] using hmD i)
  · intro i h
    have e := hi hy (hmS i) h
    exact hxy.ne' (by simpa [← e] using hmD i)
  · exact fun i j he => hm (hi (hmS i) (hmS j) he)
  · intro i
    apply disjoint_left.mpr
    rintro _ ⟨s, rfl⟩ ⟨t, he⟩
    have hz := (c i).somePath_mem t
    apply short.somePath_mem s
    exact he ▸ image_mono sdiff_subset hz
  · intro i
    apply disjoint_mapped_paths hi inter_subset_right (hci i) _ (a i) (c i)
    apply disjoint_left.mpr
    rintro z ⟨hz | he, _⟩ ⟨hs, hn⟩
    · exact (show dist z x < r from hz).ne (show dist z x = r from hs)
    · exact hn he
  · intro i
    apply disjoint_mapped_paths hi inter_subset_right (hci i) _ (b i) (c i)
    apply disjoint_left.mpr
    rintro z ⟨hz | he, _⟩ ⟨hs, hn⟩
    · exact (show r < dist z x from hz).ne' (show dist z x = r from hs)
    · exact hn he
  · intro i j h
    apply disjoint_mapped_paths hi inter_subset_right inter_subset_right _ (a i) (b j)
    apply disjoint_left.mpr
    rintro z ⟨hz | he, _⟩ ⟨hw | he', _⟩
    · exact (show dist z x < r from hz).asymm hw
    · exact (show dist z x < r from hz).ne ((show z = m j from he') ▸ hmD j)
    · exact (show r < dist z x from hw).ne' ((show z = m i from he) ▸ hmD i)
    · exact h (hm ((show z = m i from he).symm.trans he'))

private theorem complex_embedding {S : Set ℂ} (hS : Sᶜ.Countable)
    (g : S → ℂ) (hg : Continuous g) (hi : Injective g) : IsEmbedding g := by
  classical
  let f (z : ℂ) := if h : z ∈ S then g ⟨z, h⟩ else 0
  have he : S.domRestrict f = g := funext fun z => dite_eq_left z.prop
  have cf : ContinuousOn f S := continuousOn_iff_continuous_domRestrict.mpr (he ▸ hg)
  have fi : InjOn f S := by
    intro a ha b hb eq
    exact congrArg Subtype.val (hi (show g ⟨a, ha⟩ = g ⟨b, hb⟩ by simpa [f, ha, hb] using eq))
  rw [← he]
  apply isEmbedding_of_circle_barriers hS cf fi
  exact fun _ hx _ hy _ hr hC hxy => circle_barrier hS cf fi hx hy hr hC hxy

/-- Every continuous injection of a co-countable planar subspace into the plane is an
embedding. -/
theorem isEmbedding_of_cocountable {S : Set (ℝ × ℝ)} (hS : Sᶜ.Countable)
    (g : S → ℝ × ℝ) (hg : Continuous g) (hinj : Injective g) : IsEmbedding g := by
  let e := Complex.equivRealProdCLM.toHomeomorph
  let h : (e ⁻¹' S : Set ℂ) ≃ₜ S := e.sets rfl
  have H := complex_embedding (S := e ⁻¹' S) (hS.preimage e.injective) (e.symm ∘ g ∘ h)
    (e.symm.continuous.comp (hg.comp h.continuous)) (e.symm.injective.comp (hinj.comp h.injective))
  have E := e.isEmbedding.comp (H.comp h.symm.isEmbedding)
  convert E using 1
  funext a
  simp only [comp_apply, Homeomorph.apply_symm_apply]

end TopologyByExample.OpenProblems.Solutions.TbeOp4000
