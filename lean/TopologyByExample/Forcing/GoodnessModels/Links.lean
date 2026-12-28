/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GoodnessModels.Clustering
public import TopologyByExample.Forcing.GoodnessModels.Requirements

/-!
# Good classes make proposals good

Let the sets of natural numbers, the requirements and the proposals be sections of labelled sets. A
bundle is given by finitely many of them, at finitely many labels. We show that it is the section of
one labelled set of finite sets of points at one label, which combines the given ones. The reason
is that a bundle is determined by all colourings of the natural numbers with finitely many colours,
and these form a compact space. So membership in the bundle is an open condition on the labels.

Hence the proposals are good if the labelled sets for the bundles belong to a good class. This is
the point at which arbitrary labels are allowed, while the labelled sets belong to a small class.

* `column`: the labels combined in one label;
* `bundleSet`, `sect_bundleSet`: the labelled set for the bundles;
* `Proposal.good_of_goodClass`: proposals from a good class are good.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.GoodnessModels

/-- The label with number `i` which is combined in the label `z`. -/
def column (i : ℕ) (z : Label) : Label := fun m ↦ z (Nat.pair i m)

theorem continuous_column (i : ℕ) : Continuous (column i) :=
  continuous_pi fun _ ↦ continuous_apply _

namespace Proposal

variable {ι P : Type*}

/-- A proposal with labels. -/
abbrev Labelled (ι P : Type*) := ι → Set (List Bool × (Finset ℕ × Finset P))

/-- The proposal given by a label. -/
def Labelled.at (f : Labelled ι P) (z : Label) : Proposal ι P := fun H ↦ sect (f H) z

/-- The labelled requirement of a labelled proposal for the index `H`. -/
def Labelled.req (f : Labelled ι P) (H : ι) : Set (List Bool × Finset ℕ) :=
  {q | ∃ Y, (q.1, (q.2, Y)) ∈ f H}

theorem Labelled.sect_req (f : Labelled ι P) (H : ι) (z : Label) :
    sect (f.req H) z = Proposal.req (f.at z) H := by
  ext s
  constructor
  · rintro ⟨k, Y, h⟩
    exact ⟨(s, Y), ⟨k, h⟩, rfl⟩
  · rintro ⟨⟨s, Y⟩, ⟨k, h⟩, rfl⟩
    exact ⟨k, Y, h⟩

section Bundle

variable {n₁ n₂ n₃ : ℕ} (A : Fin n₁ → Set (List Bool × ℕ))
  (S : Fin n₂ → Set (List Bool × Finset ℕ)) (f : Fin n₃ → Labelled ι P) (k m : ℕ)

/-- The bundle given by finitely many labelled sets, at the labels combined in `z`. -/
def bundleAt (z : Label) : Set (Finset P) :=
  Bundle (⋂ a, sect (A a) (column a z)) (range fun a ↦ sect (S a) (column (n₁ + a) z))
    (range fun a ↦ (f a).at (column (n₁ + n₂ + a) z)) k m

/-- The labelled set for a bundle. -/
def bundleSet : Set (List Bool × Finset P) := stems (bundleAt A S f k m)

/-- Membership in a bundle is an open condition on the label. -/
theorem isOpen_bundleAt (Y : Finset P) : IsOpen {z | Y ∈ bundleAt A S f k m z} := by
  have hA : ∀ n, IsOpen {q : Label × (ℕ → Fin m) | n ∈ ⋂ a, sect (A a) (column a q.1)} := by
    intro n
    simp only [mem_iInter, ofPred_forall]
    exact isOpen_iInter_of_finite fun a ↦
      (isOpen_sect (A a) n).preimage ((continuous_column a).comp continuous_fst)
  have hc (n : ℕ) (e : Fin m) : IsOpen {q : Label × (ℕ → Fin m) | q.2 n = e} := by
    have h1 : Continuous fun q : Label × (ℕ → Fin m) ↦ q.2 n :=
      (continuous_apply n).comp continuous_snd
    exact (isOpen_discrete ({e} : Set (Fin m))).preimage h1
  have hs (s : Finset ℕ) (e : Fin m) : IsOpen {q : Label × (ℕ → Fin m) |
      ∀ n ∈ s, n ∈ (⋂ a, sect (A a) (column a q.1)) ∧ k ≤ n ∧ q.2 n = e} := by
    simp only [ofPred_forall]
    exact isOpen_biInter_finset fun n _ ↦ (hA n).and (isOpen_const.and (hc n e))
  have hcatch (Z : Finset (Finset ℕ × Finset P)) : IsOpen {q : Label × (ℕ → Fin m) |
      Catches (⋂ a, sect (A a) (column a q.1)) (range fun a ↦ sect (S a) (column (n₁ + a) q.1))
        (range fun a ↦ (f a).at (column (n₁ + n₂ + a) q.1)) k Z q.2} := by
    simp only [Catches, forall_mem_range, ofPred_exists, ofPred_and, ofPred_forall]
    refine isOpen_iUnion fun e ↦ (isOpen_iInter_of_finite fun a ↦ isOpen_iUnion fun s ↦ ?_).inter
      (isOpen_iInter_of_finite fun a ↦ isOpen_iUnion fun p ↦ ?_)
    · refine ((isOpen_sect (S a) s).preimage
        ((continuous_column _).comp continuous_fst)).inter ?_
      simpa only [ofPred_and, ofPred_forall] using hs s e
    · refine isOpen_const.inter ((isOpen_iUnion fun H ↦ (isOpen_sect (f a H) p).preimage
        ((continuous_column _).comp continuous_fst)).inter ?_)
      simpa only [ofPred_and, ofPred_forall] using hs p.1 e
  have hall (Z : Finset (Finset ℕ × Finset P)) : IsOpen {z : Label | ∀ c : ℕ → Fin m,
      Catches (⋂ a, sect (A a) (column a z)) (range fun a ↦ sect (S a) (column (n₁ + a) z))
        (range fun a ↦ (f a).at (column (n₁ + n₂ + a) z)) k Z c} := by
    have h1 := isClosedMap_fst_of_compactSpace (X := Label) (Y := ℕ → Fin m) _
      (hcatch Z).isClosed_compl
    convert h1.isOpen_compl using 1
    ext z
    simp
  have hY : {z | Y ∈ bundleAt A S f k m z} = ⋃ Z : Finset (Finset ℕ × Finset P),
      {_z | ∀ y, y ∈ Y ↔ ∃ p ∈ Z, y ∈ p.2} ∩ {z | ∀ c : ℕ → Fin m,
        Catches (⋂ a, sect (A a) (column a z)) (range fun a ↦ sect (S a) (column (n₁ + a) z))
          (range fun a ↦ (f a).at (column (n₁ + n₂ + a) z)) k Z c} := by
    ext z
    simp only [mem_iUnion]
    rfl
  rw [hY]
  exact isOpen_iUnion fun Z ↦ isOpen_const.inter (hall Z)

theorem sect_bundleSet (z : Label) : sect (bundleSet A S f k m) z = bundleAt A S f k m z :=
  sect_stems (isOpen_bundleAt A S f k m) z

end Bundle

/-- Finitely many labels in `Z` can be combined in one label in `Z`. -/
def Combines (Z : Set Label) : Prop :=
  ∀ (n : ℕ) (y : ℕ → Label), (∀ i < n, y i ∈ Z) → ∃ z ∈ Z, ∀ i < n, column i z = y i

/-- The sections of the members of `𝓐` at labels in `Z`. -/
def sections {α : Type*} (𝓐 : Set (Set (List Bool × α))) (Z : Set Label) : Set (Set α) :=
  {A | ∃ B ∈ 𝓐, ∃ z ∈ Z, A = sect B z}

/-- The proposals given by the members of `𝓕` and the labels in `Z`. -/
def proposals (𝓕 : Set (Labelled ι P)) (Z : Set Label) : Set (Proposal ι P) :=
  {g | ∃ f ∈ 𝓕, ∃ z ∈ Z, g = f.at z}

private theorem exists_fin {α β : Type*} {s : Set α} (hs : s.Finite) {𝓐 : Set β} {Z : Set Label}
    {g : β → Label → α} (h : ∀ a ∈ s, ∃ b ∈ 𝓐, ∃ z ∈ Z, a = g b z) :
    ∃ (n : ℕ) (b : Fin n → β) (z : Fin n → Label), (∀ i, b i ∈ 𝓐) ∧ (∀ i, z i ∈ Z) ∧
      s = range fun i ↦ g (b i) (z i) := by
  obtain ⟨n, t, -, rfl⟩ := hs.fin_param
  choose b hb z hz ht using fun i ↦ h (t i) (mem_range_self i)
  exact ⟨n, b, z, hb, hz, congrArg range (funext ht)⟩

/-- **Proposals from a good class are good.** Let the sets in `B`, the requirements in `R` and the
proposals in `F` be sections of labelled sets, at labels in `Z`. If the labelled sets for the
bundles belong to a good class, then the proposals are good. -/
theorem good_of_goodClass {Z : Set Label} (hZ : Combines Z)
    {𝓜 : Set (Set (List Bool × Finset P))} {w : ι → Set P} {hit : Set P}
    (hgood : GoodClass Z 𝓜 w hit) {𝓐 : Set (Set (List Bool × ℕ))}
    {𝓢 : Set (Set (List Bool × Finset ℕ))} {𝓕 : Set (Labelled ι P)}
    (hM : ∀ (n₁ n₂ n₃ : ℕ) (A : Fin n₁ → Set (List Bool × ℕ))
      (S : Fin n₂ → Set (List Bool × Finset ℕ)) (f : Fin n₃ → Labelled ι P) (k m : ℕ),
      (∀ a, A a ∈ 𝓐) → (∀ a, S a ∈ 𝓢 ∨ ∃ g ∈ 𝓕, ∃ H, S a = g.req H) → (∀ a, f a ∈ 𝓕) →
        bundleSet A S f k m ∈ 𝓜) :
    Good (sections 𝓐 Z) (sections 𝓢 Z) (proposals 𝓕 Z) w hit := by
  intro b hb hbf r hr hrf J hJ hJf k m hcl
  obtain ⟨n₁, A, x, hA, hx, rfl⟩ := exists_fin (g := sect) hbf hb
  obtain ⟨n₂, S, y, hS, hy, rfl⟩ := exists_fin (g := sect)
    (𝓐 := {S | S ∈ 𝓢 ∨ ∃ g ∈ 𝓕, ∃ H, S = g.req H}) (Z := Z) hrf fun T hT ↦ by
      obtain ⟨S, hS, z, hz, rfl⟩ | ⟨_, ⟨g, hg, z, hz, rfl⟩, H, rfl⟩ := hr hT
      · exact ⟨S, .inl hS, z, hz, rfl⟩
      · exact ⟨g.req H, .inr ⟨g, hg, H, rfl⟩, z, hz, (g.sect_req H z).symm⟩
  obtain ⟨n₃, f, t, hf, ht, rfl⟩ := exists_fin (g := Labelled.at) hJf hJ
  let c (i : ℕ) : Label := if h : i < n₁ then x ⟨i, h⟩ else
    if h : i - n₁ < n₂ then y ⟨i - n₁, h⟩ else
      if h : i - n₁ - n₂ < n₃ then t ⟨i - n₁ - n₂, h⟩ else fun _ ↦ false
  obtain ⟨z, hz, hzc⟩ := hZ (n₁ + n₂ + n₃) c fun i hi ↦ by
    simp only [c]
    split_ifs with h1 h2 h3
    exacts [hx _, hy _, ht _, by omega]
  have h1 (a : Fin n₁) : column a z = x a := by
    rw [hzc a (by omega)]
    simp [c]
  have h2 (a : Fin n₂) : column (n₁ + a) z = y a := by
    rw [hzc _ (by omega)]
    simp [c]
  have h3 (a : Fin n₃) : column (n₁ + n₂ + a) z = t a := by
    rw [hzc _ (by omega)]
    have h4 : ¬n₁ + n₂ + (a : ℕ) < n₁ := by omega
    have h5 : ¬n₁ + n₂ + (a : ℕ) - n₁ < n₂ := by omega
    have h6 : n₁ + n₂ + (a : ℕ) - n₁ - n₂ = a := by omega
    simp [c, h4, h5, h6]
  have h4 : sect (bundleSet A S f k m) z = Bundle (⋂₀ range fun a ↦ sect (A a) (x a))
      (range fun a ↦ sect (S a) (y a)) (range fun a ↦ (f a).at (t a)) k m := by
    rw [sect_bundleSet, bundleAt, sInter_range]
    simp only [h1, h2, h3]
  rw [← h4] at hcl ⊢
  exact hgood _ (hM _ _ _ A S f k m hA hS hf) z hz hcl

end Proposal

end TopologyByExample.GoodnessModels
