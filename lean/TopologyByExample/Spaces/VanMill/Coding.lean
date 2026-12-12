/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VanMill.Diagonal
public import Mathlib.Topology.MetricSpace.Perfect
public import Mathlib.Topology.Algebra.Group.Subgroup

/-!
# Coding maps on subgroups by closed sets

To apply van Mill's diagonal argument we can avoid extending a continuous map to a larger
domain. Its graph is relatively closed in the product of its domain with the ambient group,
so an ambient closed set recovers its values at every point of the domain. We store a
countable set of omitted points separately and prescribe zero there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.VanMill

variable {G : Type} [TopologicalSpace G] [PolishSpace G] [AddCommGroup G]

omit [TopologicalSpace G] [PolishSpace G] [AddCommGroup G] in
private theorem enumerate_closed {X : Type} [TopologicalSpace X] [SecondCountableTopology X]
    (hc : #G = 𝔠) :
    ∃ C : G → Set X, (∀ i, IsClosed (C i)) ∧ ∀ F : Set X, IsClosed F → ∃ i, C i = F := by
  obtain ⟨B, hB, -, hb⟩ := TopologicalSpace.exists_countable_basis X
  let : Countable B := hB.to_subtype
  let D := {F : Set X // IsClosed F}
  let code : D → Set B := fun F ↦ {U | U.val ⊆ F.valᶜ}
  have hinj : Function.Injective code := by
    have recover (F : D) : F.valᶜ = ⋃ U ∈ code F, U.val := by
      refine Subset.antisymm ?_ (iUnion₂_subset fun U hU ↦ hU)
      intro x hx
      obtain ⟨U, hU, hxU, hsub⟩ := hb.exists_subset_of_mem_open hx F.property.isOpen_compl
      exact mem_iUnion₂.mpr ⟨⟨U, hU⟩, hsub, hxU⟩
    intro F F' h
    apply Subtype.ext
    apply compl_injective
    rw [recover F, recover F', h]
  have hcard : #D ≤ #G := by
    refine (mk_le_of_injective hinj).trans ?_
    rw [mk_set, hc, ← two_power_aleph0]
    exact power_le_power_left two_ne_zero mk_le_aleph0
  have : Nonempty D := ⟨⟨∅, isClosed_empty⟩⟩
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hcard
  obtain ⟨g, hg⟩ := e.injective.hasLeftInverse
  exact ⟨fun i ↦ (g i).val, fun i ↦ (g i).property, fun F hF ↦
    ⟨e ⟨F, hF⟩, congrArg Subtype.val (hg ⟨F, hF⟩)⟩⟩

private def omitted : Option (ℕ → G) → Set G
  | none => ∅
  | some s => range s

private noncomputable def decode (F : Set (G × G)) (a : Option (ℕ → G)) (x : G) : G := by
  classical
  exact if h : x ∉ omitted a ∧ ∃ y, (x, y) ∈ F then h.2.choose else 0

private theorem code_map (H : AddSubgroup G) (A : Set H) (hA : A.Countable)
    (f : H → H) (hf : ContinuousOn f Aᶜ) :
    ∃ (F : Set (G × G)) (a : Option (ℕ → G)), IsClosed F ∧
      (∀ x : H, decode F a x ∈ H) ∧ ∀ x ∈ Aᶜ, decode F a x = (f x : G) := by
  have he : ∃ a : Option (ℕ → G), omitted a = Subtype.val '' A := by
    rcases A.eq_empty_or_nonempty with h | h
    · exact ⟨none, by rw [h, image_empty]; rfl⟩
    obtain ⟨s, hs⟩ := (hA.image Subtype.val).exists_eq_range (h.image _)
    exact ⟨some s, hs.symm⟩
  obtain ⟨a, ha⟩ := he
  let e : ↥Aᶜ → G := fun x ↦ x.val.val
  have hi : IsInducing e :=
    IsEmbedding.subtypeVal.isInducing.comp IsEmbedding.subtypeVal.isInducing
  let g : ↥Aᶜ → G := fun x ↦ f x.val
  have hg : Continuous g := continuous_subtypeVal.comp hf.domRestrict
  obtain ⟨F, hF, hgraph⟩ := (hi.prodMap (IsInducing.id (X := G))).isClosed_iff.mp
    hg.isClosed_graph
  have agrees (x : H) (hx : x ∈ Aᶜ) : decode F a x = (f x : G) := by
    have hxy (y : G) : (x.val, y) ∈ F ↔ (f x : G) = y := by
      change ((⟨x, hx⟩ : ↥Aᶜ), y) ∈ Prod.map e id ⁻¹' F ↔ _
      rw [hgraph, Function.mem_graph]
    have h : x.val ∉ omitted a ∧ ∃ y, (x.val, y) ∈ F := by
      refine ⟨?_, _, (hxy _).mpr rfl⟩
      rw [ha]
      rintro ⟨z, hz, heq⟩
      exact hx ((Subtype.ext heq : z = x) ▸ hz)
    rw [decode, dite_eq_left h]
    exact ((hxy _).mp h.2.choose_spec).symm
  refine ⟨F, a, hF, ?_, agrees⟩
  intro x
  by_cases hx : x ∈ A
  · have h : x.val ∈ omitted a := ha.symm ▸ mem_image_of_mem Subtype.val hx
    rw [decode, dite_eq_right fun hn ↦ hn.1 h]
    exact H.zero_mem
  rw [agrees x hx]
  exact (f x).property

/-- A proper subgroup meeting every uncountable closed set in continuum many points.
For a continuous map from a co-countable subspace into the subgroup, either its value
or its displacement belongs to a fixed set of size less than the continuum. -/
public theorem coded (hG : ∀ x : G, x + x = 0) (hc : #G = 𝔠) :
    ∃ H : AddSubgroup G, H ≠ ⊤ ∧
      (∀ K : Set G, IsClosed K → ¬ K.Countable → #↥(K ∩ (H : Set G)) = 𝔠) ∧
      ∀ (A : Set H), A.Countable → ∀ f : H → H, ContinuousOn f Aᶜ →
        ∃ S : Set H, #S < 𝔠 ∧ ∀ x ∈ Aᶜ, f x ∈ S ∨ f x + x ∈ S := by
  classical
  obtain ⟨C, hC, hcover⟩ := enumerate_closed (X := G) hc
  obtain ⟨D, -, hgraphs⟩ := enumerate_closed (X := G × G) hc
  let I := G × Option (ℕ → G)
  have hI : #I = 𝔠 := by
    unfold I
    simp only [mk_prod, mk_option, mk_arrow, lift_id, hc, mk_nat, continuum_power_aleph0,
      Cardinal.add_one_eq aleph0_lt_continuum.le, Cardinal.mul_eq_self aleph0_lt_continuum.le]
  let K (i : I) : Set G := if (C i.1).Countable then univ else C i.1
  have hK (i : I) : #(K i) = 𝔠 := by
    unfold K
    split
    · exact mk_univ.trans hc
    next h =>
      obtain ⟨f, hf, -, hinj⟩ := (hC i.1).exists_nat_bool_injection_of_not_countable h
      refine le_antisymm ((mk_set_le _).trans_eq hc) ?_
      have he : #(ℕ → Bool) = 𝔠 := by simp [mk_pi, two_power_aleph0]
      exact he.ge.trans ((mk_range_eq f hinj).ge.trans (mk_le_mk_of_subset hf))
  obtain ⟨H, hproper, hhit, hmap⟩ := diagonal hG hI (fun i ↦ decode (D i.1) i.2) K hK
  refine ⟨H, hproper, ?_, ?_⟩
  · intro L hL hn
    obtain ⟨i, hi⟩ := hcover L hL
    simpa only [K, hi, ite_eq_right hn] using hhit (i, none)
  · intro A hA f hf
    obtain ⟨F, a, hF, hmem, hagree⟩ := code_map H A hA f hf
    obtain ⟨i, rfl⟩ := hgraphs F hF
    rcases hmap (i, a) with ⟨x, hx, hn⟩ | ⟨S, hS, hs⟩
    · exact (hn (hmem ⟨x, hx⟩)).elim
    refine ⟨Subtype.val ⁻¹' S, (mk_preimage_of_injective _ _ Subtype.val_injective).trans_lt hS,
      fun x hx ↦ ?_⟩
    have h : decode (D i) a x ∈ S ∨ decode (D i) a x + x.val ∈ S := hs x.val
    rw [hagree x hx] at h
    exact h

end TopologyByExample.VanMill
