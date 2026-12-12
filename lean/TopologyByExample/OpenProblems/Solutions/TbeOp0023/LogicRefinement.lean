/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.MetricSpace.Polish

/-!
# Polish refinements for actions on spaces of structures

One can make countably many closed sets clopen while preserving continuity of a group
action, provided the group permutes the sets and each translation of an index is locally
constant in the group variable. This applies to families indexed by finite tuples.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.LogicRefinement

variable {X G I : Type*} [t : TopologicalSpace X] [TopologicalSpace G]

/-- Joint continuity of an action in a specified topology on the space acted on. -/
def Joint (act : G → X → X) (u : TopologicalSpace X) : Prop :=
  letI := u
  Continuous (uncurry act)

private theorem weaker {act : G → X → X} {u : TopologicalSpace X} (h : Joint act u)
    (htu : t ≤ u) : @Continuous _ _ (@instTopologicalSpaceProd G X _ t) u (uncurry act) := by
  have hid : Continuous[t, u] (id : X → X) := continuous_id_iff_le.mpr htu
  exact @Continuous.comp _ _ _ (@instTopologicalSpaceProd G X _ t)
    (@instTopologicalSpaceProd G X _ u) u id (uncurry act) h
    (@Continuous.prodMk G X _ _ u (@instTopologicalSpaceProd G X _ t) Prod.fst Prod.snd
      (@continuous_fst G X _ t)
      (@Continuous.comp _ _ _ (@instTopologicalSpaceProd G X _ t) t u _ _ hid
        (@continuous_snd G X _ t)))

/-- Take a common Polish refinement preserving joint continuity. -/
theorem combine [PolishSpace X] [Countable I] {act : G → X → X} (h : Joint act t)
    (u : I → TopologicalSpace X) (hle : ∀ i, u i ≤ t)
    (hp : ∀ i, @PolishSpace X (u i)) (ha : ∀ i, Joint act (u i)) :
    ∃ v : TopologicalSpace X, v ≤ t ∧ @PolishSpace X v ∧ Joint act v ∧ ∀ i, v ≤ u i := by
  let a := fun i : Option I => i.elim t u
  have hv : ∀ i, Joint act (a i) := Option.forall.mpr ⟨h, ha⟩
  refine ⟨⨅ i, a i, iInf_le a none, PolishSpace.iInf ⟨none, Option.forall.mpr ⟨le_rfl, hle⟩⟩
    (Option.forall.mpr ⟨‹PolishSpace X›, hp⟩), ?_, fun i => iInf_le a (some i)⟩
  let := ⨅ i, a i
  exact continuous_iInf_rng.mpr fun i => weaker (hv i) (iInf_le a i)

omit [TopologicalSpace G] in
/-- Split the space along a closed set. Continuity into the split space amounts to ordinary
continuity together with clopenness of the preimage. -/
private theorem split [PolishSpace X] {s : Set X} (hs : IsClosed s) :
    ∃ u : TopologicalSpace X, u ≤ t ∧ @PolishSpace X u ∧ @IsClopen X u s ∧
      ∀ (f : G × X → X) (v : TopologicalSpace (G × X)), Continuous[v, t] f →
        @IsClopen _ v (f ⁻¹' s) → Continuous[v, u] f := by
  classical
  let e : s ⊕ (sᶜ : Set X) ≃ X := Equiv.Set.sumCompl s
  have := hs.polishSpace
  have := hs.isOpen_compl.polishSpace
  let u := coinduced e instTopologicalSpaceSum
  let := t
  have le : u ≤ t := by
    rw [← continuous_iff_coinduced_le]
    exact continuous_sum_dom.mpr ⟨continuous_subtypeVal, continuous_subtypeVal⟩
  refine ⟨u, le, ?_, ⟨hs.mono le, ?_⟩, ?_⟩
  · unfold u
    rw [← e.induced_symm]
    exact e.symm.polishSpace_induced
  · rw [isOpen_coinduced, isOpen_sum_iff]
    simp [preimage_preimage, e]
  intro f v hf hfs
  let := v
  rw [continuous_def]
  intro b hb
  rw [isOpen_coinduced, isOpen_sum_iff] at hb
  obtain ⟨b₁, h₁, hb₁⟩ := isOpen_induced_iff.mp hb.1
  obtain ⟨b₂, h₂, hb₂⟩ := isOpen_induced_iff.mp hb.2
  have eq : b = (b₁ ∩ s) ∪ (b₂ ∩ sᶜ) := by
    ext x
    by_cases hx : x ∈ s
    · simpa [hx, e, iff_comm] using Set.ext_iff.mp hb₁ ⟨x, hx⟩
    · simpa [hx, e, iff_comm] using Set.ext_iff.mp hb₂ ⟨x, hx⟩
  rw [eq, preimage_union, preimage_inter, preimage_inter, preimage_compl]
  exact ((h₁.preimage hf).inter hfs.2).union ((h₂.preimage hf).inter hfs.1.isOpen_compl)

private theorem open_action {s : I → Set X} {act : G → X → X}
    (move : G → I → I) (hmove : ∀ g i, ∀ᶠ g' in 𝓝 g, move g' i = move g i)
    (heq : ∀ g i x, act g x ∈ s i ↔ x ∈ s (move g i))
    (hs : ∀ i, IsOpen (s i)) (i : I) : IsOpen (uncurry act ⁻¹' s i) := by
  refine isOpen_iff_mem_nhds.mpr ?_
  rintro ⟨g, x⟩ hx
  have h₁ := (continuous_fst : Continuous (Prod.fst : G × X → G)).continuousAt
    (x := (g, x)) (hmove g i)
  have h₂ := (hs (move g i)).mem_nhds ((heq g i x).mp hx)
  have h₃ := (continuous_snd : Continuous (Prod.snd : G × X → X)).continuousAt
    (x := (g, x)) h₂
  exact Filter.mem_of_superset (Filter.inter_mem h₁ h₃) fun ⟨a, b⟩ ⟨ha, hb⟩ =>
    (heq a i b).mpr (by rw [show move a i = move g i from ha]; exact hb)

/-- Make an equivariant family of closed sets clopen without losing joint continuity. -/
theorem refineClosed [PolishSpace X] [Countable I] {act : G → X → X}
    (s : I → Set X) (hs : ∀ i, IsClosed (s i)) (h : Joint act t)
    (move : G → I → I) (hmove : ∀ g i, ∀ᶠ g' in 𝓝 g, move g' i = move g i)
    (heq : ∀ g i x, act g x ∈ s i ↔ x ∈ s (move g i)) :
    ∃ v : TopologicalSpace X, v ≤ t ∧ @PolishSpace X v ∧ Joint act v ∧
      ∀ i, @IsClopen X v (s i) := by
  choose u hle hp hc hi using fun i => split (G := G) (hs i)
  let a := fun i : Option I => i.elim t u
  let v := ⨅ i, a i
  have le : v ≤ t := iInf_le a none
  have cv : ∀ i, @IsClopen X v (s i) := by
    intro i
    have l : v ≤ u i := iInf_le a (some i)
    exact ⟨(hc i).1.mono l, (hc i).2.mono l⟩
  refine ⟨v, le, PolishSpace.iInf ⟨none, Option.forall.mpr ⟨le_rfl, hle⟩⟩
    (Option.forall.mpr ⟨‹@PolishSpace X t›, hp⟩), ?_, cv⟩
  have hw := weaker h le
  apply (continuous_iInf_rng (t₂ := a)).mpr
  rintro (_ | i)
  · exact hw
  apply hi i _ _ hw
  refine ⟨isOpen_compl_iff.mp ?_, open_action (t := v) move hmove heq (fun j => (cv j).2) i⟩
  rw [← preimage_compl]
  exact open_action (t := v) (s := fun j => (s j)ᶜ) move hmove
    (fun g j x => not_congr (heq g j x)) (fun j => (cv j).1.isOpen_compl) i

end TopologyByExample.LogicRefinement
