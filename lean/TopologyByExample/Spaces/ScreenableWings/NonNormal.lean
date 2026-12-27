/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ScreenableWings.Full
public import TopologyByExample.Theorems.SparseTwin007

/-!
# Inseparable closed copies in the split wings space

Only continuum many labels occur when finitely many are chosen at each sequence.
A separable product gives countably many tables matching every finite demand.
Colour the sequences by table and length, then apply the full set lemma.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function Cardinal Ordinal TopologicalSpace

namespace TopologyByExample.ScreenableWings

open Space

private theorem labels_small (L : F → Finset Label) :
    ∃ S : Set Label, (∀ x, ∀ g ∈ L x, g ∈ S) ∧ #S ≤ #(ℕ → Bool) := by
  classical
  choose f hf using fun x ↦ ((L x).countable_toSet.insert (fun _ ↦ 0)).exists_eq_range
    (insert_nonempty _ _)
  refine ⟨range (fun p : F × ℕ ↦ f p.1 p.2), ?_, mk_range_le.trans ?_⟩
  · intro x g hg
    obtain ⟨n, hn⟩ := (show g ∈ range (f x) by rw [← hf]; exact mem_insert_of_mem _ hg)
    exact ⟨(x, n), hn⟩
  have hω : #OmegaOne = ℵ₁ := by
    change #(ω₁ : Ordinal.{0}).ToType = _
    rw [mk_toType, Ordinal.card_omega]
  have hF : #F ≤ 𝔠 := by
    rw [F, mk_arrow, Cardinal.lift_id, Cardinal.lift_id, hω, mk_nat]
    exact (power_le_power_right aleph_one_le_continuum).trans_eq continuum_power_aleph0
  simp only [mk_prod, mk_arrow ℕ Bool, Cardinal.lift_id, mk_nat, mk_bool, two_power_aleph0]
  exact (mul_le_mul' hF (le_refl ℵ₀)).trans_eq continuum_mul_aleph0

private theorem tables (L : F → Finset Label) :
    ∃ z : ℕ → Label → ℕ, ∀ x, ∃ i, ∀ g ∈ L x, z i g = g x := by
  classical
  obtain ⟨S, hs, ⟨e⟩⟩ := labels_small L
  have : SeparableSpace (S → ℕ) :=
    OpenProblems.Solutions.CompactAbelian.separableSpace_pi_of_injective e e.injective
  obtain ⟨d, hd⟩ := exists_dense_seq (S → ℕ)
  let fill (v : S → ℕ) (g : Label) := if h : g ∈ S then v ⟨g, h⟩ else 0
  refine ⟨fun i ↦ fill (d i), fun x ↦ ?_⟩
  let C (g : Label) := {v : S → ℕ | fill v g = g x}
  have ho : IsOpen (⋂ g ∈ L x, C g) := by
    apply isOpen_biInter_finset
    intro g hg
    simp only [C, fill, dite_eq_left (hs x g hg)]
    exact (isOpen_discrete ({g x} : Set ℕ)).preimage
      (continuous_apply (A := fun _ : S ↦ ℕ) ⟨g, hs x g hg⟩)
  have hne : (⋂ g ∈ L x, C g).Nonempty := by
    refine ⟨fun s ↦ s.val x, mem_iInter₂.mpr fun g hg ↦ ?_⟩
    simp only [C, mem_ofPred_eq, fill, dite_eq_left (hs x g hg)]
  obtain ⟨i, hi⟩ := hd.exists_mem_open ho hne
  exact ⟨i, mem_iInter₂.mp hi⟩

theorem not_normal : ¬ NormalSpace Space := by
  classical
  intro hn
  have hdis : Disjoint (range (vertex false)) (range (vertex true)) := by
    rw [disjoint_left]
    rintro _ ⟨x, rfl⟩ ⟨y, he⟩
    cases he
  obtain ⟨U, V, hu, hv, hu', hv', hd⟩ :=
    normal_separation (side_closed false) (side_closed true) hdis
  choose n L _hL hU using fun x ↦ open_iff.mp hu false x (hu' (mem_range_self _))
  choose m M _hM hV using fun x ↦ open_iff.mp hv true x (hv' (mem_range_self _))
  obtain ⟨z, hz⟩ := tables fun x ↦ L x ∪ M x
  choose i hi using hz
  let k (x : F) := max (n x) (m x)
  obtain ⟨x, y, hxy, ht⟩ := full_set (fun x ↦ (k x, i x)) Prod.fst
  have hk : k x = k y := congrArg Prod.fst hxy
  have he : i x = i y := congrArg Prod.snd hxy
  let e : Edge := ⟨fun b ↦ if b then y else x, k x, ht, z (i x)⟩
  refine disjoint_left.mp hd (show link e ∈ U from ?_) ?_
  · exact hU x ⟨le_max_left _ _, Same.refl _ _,
      fun g hg ↦ hi x g (Finset.mem_union_left _ hg)⟩
  exact hV y ⟨(le_max_right _ _).trans_eq hk.symm, Same.refl _ _,
    fun g hg ↦ (congrArg (fun j ↦ z j g) he).trans (hi y g (Finset.mem_union_right _ hg))⟩

end TopologyByExample.ScreenableWings
