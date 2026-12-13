/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.RigidCompactCombAttachment
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Integer-shift chain of rigid squares

A $\mathbb{Z}$-indexed chain of copies of `RigidSquare`, identifying the corner $(1,1)$ of copy
$m$ with the corner $(0,0)$ of copy $m + 1$. A point disconnects the chain into two non-compact
open sets if and only if it is one of the gluing points $g_m$. Hence every homeomorphism permutes
the gluing points and the open interiors of the copies; by rigidity of `RigidSquare` it restricts
to the canonical identification on each copy and is therefore an integer shift. Thus the space is
Hausdorff with $\operatorname{Homeo}(X) \cong \mathbb{Z}$ (countable, abelian, non-torsion).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Function Topology TopologicalSpace unitInterval

namespace TopologyByExample.Spaces.IntegerShiftRigidSpace

/-- The lower-left base corner `(0, 0)` of `RigidSquare`. -/
noncomputable def ptA : RigidSquare := RigidAttachment.baseIncl ((0 : I), (0 : I))

/-- The upper-right base corner `(1, 1)` of `RigidSquare`. -/
noncomputable def ptB : RigidSquare := RigidAttachment.baseIncl ((1 : I), (1 : I))

private theorem ptA_ne_ptB : ptA ≠ ptB := fun h ↦
  zero_ne_one (congrArg (fun p : RigidSquare ↦ (RigidAttachment.baseRetract p).1) h)

/-- Carrier of the `ℤ`-chain of rigid squares: each point has a unique representative
`(m, x)` with `x ≠ ptB`. -/
abbrev Point : Type := ℤ × {x : RigidSquare // x ≠ ptB}

/-- The `m`-th gluing point `[(m, ptA)] = [(m - 1, ptB)]`. -/
noncomputable def glue (m : ℤ) : Point := (m, ⟨ptA, ptA_ne_ptB⟩)

instance : Nonempty Point := ⟨glue 0⟩

instance : Nontrivial Point := ⟨⟨glue 0, glue 1, by simp [glue]⟩⟩

/-- Canonical inclusion of the `m`-th copy of `RigidSquare` into `Point`. -/
noncomputable def copy (m : ℤ) (x : RigidSquare) : Point := by
  classical
  exact if hx : x = ptB then glue (m + 1) else (m, ⟨x, hx⟩)

private theorem copy_ptA (m : ℤ) : copy m ptA = glue m := by
  simp [copy, glue, ptA_ne_ptB]

private theorem copy_ptB (m : ℤ) : copy m ptB = glue (m + 1) := by
  simp [copy]

private theorem copy_injective (m : ℤ) : Injective (copy m) := by
  intro x y hxy
  by_cases hx : x = ptB <;> by_cases hy : y = ptB
  · exact hx.trans hy.symm
  · simp only [copy, hx, hy, ↓reduceDIte, glue] at hxy
    have hm : m + 1 = m := congrArg Prod.fst hxy
    omega
  · simp only [copy, hx, hy, ↓reduceDIte, glue] at hxy
    have hm : m = m + 1 := congrArg Prod.fst hxy
    omega
  · simp only [copy, hx, hy, ↓reduceDIte] at hxy
    exact congrArg Subtype.val (congrArg Prod.snd hxy)

/-- Weak topology induced by the copies `copy m : RigidSquare → Point`. -/
instance : TopologicalSpace Point where
  IsOpen U := ∀ m : ℤ, IsOpen (copy m ⁻¹' U)
  isOpen_univ _ := isOpen_univ
  isOpen_inter _ _ hU hV m := (hU m).inter (hV m)
  isOpen_sUnion F hF m := by
    rw [preimage_sUnion]
    exact isOpen_biUnion fun U hU ↦ hF U hU m

/-- `Point` is nonempty. -/
instance nonempty : Nonempty Point := ⟨glue 0⟩

/-- `Point` is nontrivial. -/
instance nontrivial : Nontrivial Point :=
  ⟨⟨glue 0, glue 1, fun h ↦ by
    have := congrArg Prod.fst h
    simp [glue] at this⟩⟩

private theorem continuous_copy (m : ℤ) : Continuous (copy m) := by
  rw [continuous_def]
  intro U hU
  exact hU m

private theorem isOpen_interior_image (m : ℤ) {V : Set RigidSquare} (hV : IsOpen V)
    (hA : ptA ∉ V) (hB : ptB ∉ V) : IsOpen (copy m '' V) := by
  intro k
  by_cases hkm : k = m
  · subst hkm
    rw [preimage_image_eq _ (copy_injective k)]
    exact hV
  · convert isOpen_empty
    ext x
    simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
    intro y hy hxy
    have hyB : y ≠ ptB := fun h ↦ hB (h ▸ hy)
    have hyA : y ≠ ptA := fun h ↦ hA (h ▸ hy)
    by_cases hxB : x = ptB
    · simp only [copy, hyB, hxB, ↓reduceDIte, glue] at hxy
      exact hyA (congrArg Subtype.val (congrArg Prod.snd hxy))
    · simp only [copy, hyB, hxB, ↓reduceDIte] at hxy
      exact hkm (congrArg Prod.fst hxy).symm

private theorem isOpen_glue_nbhd (m : ℤ) {U V : Set RigidSquare} (hU : IsOpen U) (hV : IsOpen V)
    (hUA : ptA ∈ U) (hUB : ptB ∉ U) (hVA : ptA ∉ V) (hVB : ptB ∈ V) :
    IsOpen (copy (m - 1) '' V ∪ copy m '' U) := by
  intro k
  by_cases hk1 : k = m - 1
  · subst hk1
    have hpre : copy (m - 1) ⁻¹' (copy (m - 1) '' V ∪ copy m '' U) = V := by
      ext x
      simp only [mem_preimage, mem_union, mem_image]
      constructor
      · rintro (⟨y, hy, hxy⟩ | ⟨y, hy, hxy⟩)
        · exact (copy_injective (m - 1) hxy) ▸ hy
        · have hyB : y ≠ ptB := fun h ↦ hUB (h ▸ hy)
          by_cases hxB : x = ptB
          · exact hxB ▸ hVB
          · simp only [copy, hyB, hxB, ↓reduceDIte] at hxy
            have := congrArg Prod.fst hxy; omega
      · intro hx; exact Or.inl ⟨x, hx, rfl⟩
    rw [hpre]; exact hV
  · by_cases hk2 : k = m
    · rw [hk2]
      have hpre : copy m ⁻¹' (copy (m - 1) '' V ∪ copy m '' U) = U := by
        ext x
        simp only [mem_preimage, mem_union, mem_image]
        constructor
        · rintro (⟨y, hy, hxy⟩ | ⟨y, hy, hxy⟩)
          · by_cases hyB : y = ptB
            · subst hyB
              rw [copy_ptB, sub_add_cancel] at hxy
              have hxA : x = ptA := by
                rw [← copy_ptA m] at hxy
                exact (copy_injective m hxy).symm
              exact hxA ▸ hUA
            · by_cases hxB : x = ptB
              · simp only [copy, hyB, hxB, ↓reduceDIte, glue] at hxy
                have := congrArg Prod.fst hxy; omega
              · simp only [copy, hyB, hxB, ↓reduceDIte] at hxy
                have := congrArg Prod.fst hxy; omega
          · exact (copy_injective m hxy) ▸ hy
        · intro hx; exact Or.inr ⟨x, hx, rfl⟩
      rw [hpre]; exact hU
    · convert isOpen_empty
      ext x
      simp only [mem_preimage, mem_union, mem_image, mem_empty_iff_false, iff_false, not_or,
        not_exists, not_and]
      refine ⟨fun y hy hxy ↦ ?_, fun y hy hxy ↦ ?_⟩
      · have hyA : y ≠ ptA := fun h ↦ hVA (h ▸ hy)
        by_cases hyB : y = ptB
        · subst hyB; rw [copy_ptB, sub_add_cancel] at hxy
          by_cases hxB : x = ptB
          · simp only [copy, hxB, ↓reduceDIte, glue] at hxy
            have := congrArg Prod.fst hxy; omega
          · simp only [copy, hxB, ↓reduceDIte, glue] at hxy
            exact hk2 (congrArg Prod.fst hxy).symm
        · by_cases hxB : x = ptB
          · simp only [copy, hyB, hxB, ↓reduceDIte, glue] at hxy
            exact hyA (congrArg Subtype.val (congrArg Prod.snd hxy))
          · simp only [copy, hyB, hxB, ↓reduceDIte] at hxy
            exact hk1 (congrArg Prod.fst hxy).symm
      · have hyB : y ≠ ptB := fun h ↦ hUB (h ▸ hy)
        by_cases hxB : x = ptB
        · simp only [copy, hyB, hxB, ↓reduceDIte, glue] at hxy
          have := congrArg Prod.fst hxy; omega
        · simp only [copy, hyB, hxB, ↓reduceDIte] at hxy
          exact hk2 (congrArg Prod.fst hxy).symm

/-- `Point` is Hausdorff. -/
theorem t2Space : T2Space Point := by
  have hT2 : T2Space RigidSquare := RigidAttachment.t2Space
  refine ⟨fun p q hpq ↦ ?_⟩
  rcases p with ⟨m, ⟨x, hxB⟩⟩
  rcases q with ⟨n, ⟨y, hyB⟩⟩
  by_cases hxA : x = ptA <;> by_cases hyA : y = ptA
  · subst hxA; subst hyA
    have hmn : m ≠ n := fun h ↦ hpq (Prod.ext h rfl)
    obtain ⟨U1, V1, hU1, hV1, hA1, hB1, hD1⟩ := t2_separation ptA_ne_ptB
    refine ⟨copy (m - 1) '' V1 ∪ copy m '' U1, copy (n - 1) '' V1 ∪ copy n '' U1,
      isOpen_glue_nbhd m hU1 hV1 hA1 (Set.disjoint_left.1 hD1.symm hB1)
        (Set.disjoint_left.1 hD1 hA1) hB1,
      isOpen_glue_nbhd n hU1 hV1 hA1 (Set.disjoint_left.1 hD1.symm hB1)
        (Set.disjoint_left.1 hD1 hA1) hB1,
      Or.inr ⟨ptA, hA1, copy_ptA m⟩, Or.inr ⟨ptA, hA1, copy_ptA n⟩, ?_⟩
    refine Set.disjoint_left.2 fun z hz1 hz2 ↦ ?_
    have hcopy_disj : ∀ k₁ k₂ u₁ u₂, u₁ ∈ U1 → u₂ ∈ U1 → copy k₁ u₁ = copy k₂ u₂ → k₁ = k₂ := by
      intro k₁ k₂ u₁ u₂ hu₁ hu₂ heq
      have h1 : u₁ ≠ ptB := fun h ↦ Set.disjoint_left.1 hD1 hu₁ (h ▸ hB1)
      have h2 : u₂ ≠ ptB := fun h ↦ Set.disjoint_left.1 hD1 hu₂ (h ▸ hB1)
      simp only [copy, h1, h2, ↓reduceDIte] at heq
      exact congrArg Prod.fst heq
    have hcopyV_disj : ∀ k₁ k₂ v₁ v₂, v₁ ∈ V1 → v₂ ∈ V1 → copy k₁ v₁ = copy k₂ v₂ → k₁ = k₂ := by
      intro k₁ k₂ v₁ v₂ hv₁ hv₂ heq
      have h1 : v₁ ≠ ptA := fun h ↦ Set.disjoint_left.1 hD1 (h ▸ hA1) hv₁
      have h2 : v₂ ≠ ptA := fun h ↦ Set.disjoint_left.1 hD1 (h ▸ hA1) hv₂
      by_cases hb1 : v₁ = ptB <;> by_cases hb2 : v₂ = ptB
      · simp only [copy, hb1, hb2, ↓reduceDIte, glue] at heq
        have := congrArg Prod.fst heq; omega
      · simp only [copy, hb1, hb2, ↓reduceDIte, glue] at heq
        exact absurd (congrArg Subtype.val (congrArg Prod.snd heq)).symm h2
      · simp only [copy, hb1, hb2, ↓reduceDIte, glue] at heq
        exact absurd (congrArg Subtype.val (congrArg Prod.snd heq)) h1
      · simp only [copy, hb1, hb2, ↓reduceDIte] at heq
        exact congrArg Prod.fst heq
    have hcopyUV : ∀ k₁ k₂ u v, u ∈ U1 → v ∈ V1 → k₁ ≠ k₂ + 1 → copy k₁ u = copy k₂ v → False := by
      intro k₁ k₂ u v hu hv hne heq
      have huB : u ≠ ptB := fun h ↦ Set.disjoint_left.1 hD1 hu (h ▸ hB1)
      have hvA : v ≠ ptA := fun h ↦ Set.disjoint_left.1 hD1 (h ▸ hA1) hv
      by_cases hvB : v = ptB
      · subst hvB; simp only [copy, huB, ↓reduceDIte, glue] at heq
        exact hne (congrArg Prod.fst heq)
      · simp only [copy, huB, hvB, ↓reduceDIte] at heq
        have huv : u = v := congrArg Subtype.val (congrArg Prod.snd heq)
        exact Set.disjoint_left.1 hD1 hu (huv ▸ hv)
    rcases hz1 with ⟨v₁, hv₁, rfl⟩ | ⟨u₁, hu₁, rfl⟩ <;>
    rcases hz2 with ⟨v₂, hv₂, heq⟩ | ⟨u₂, hu₂, heq⟩
    · exact hmn (by have := hcopyV_disj _ _ _ _ hv₁ hv₂ heq.symm; omega)
    · exact hcopyUV n (m - 1) u₂ v₁ hu₂ hv₁ (by omega) heq
    · exact hcopyUV m (n - 1) u₁ v₂ hu₁ hv₂ (by omega) heq.symm
    · exact hmn (hcopy_disj _ _ _ _ hu₁ hu₂ heq.symm)
  · subst hxA
    obtain ⟨U1, W1, hU1, hW1, hA1, hy1, hD1⟩ := t2_separation (Ne.symm hyA)
    obtain ⟨V1, W2, hV1, hW2, hB1, hy2, hD2⟩ := t2_separation (Ne.symm hyB)
    obtain ⟨U2, V2, hU2, hV2, hA2, hB2, hD3⟩ := t2_separation ptA_ne_ptB
    let U := U1 ∩ U2
    let V := V1 ∩ V2
    let W := W1 ∩ W2
    refine ⟨copy (m - 1) '' V ∪ copy m '' U, copy n '' W,
      isOpen_glue_nbhd m (hU1.inter hU2) (hV1.inter hV2) ⟨hA1, hA2⟩
        (fun h ↦ Set.disjoint_left.1 hD3 h.2 hB2) (fun h ↦ Set.disjoint_left.1 hD3 hA2 h.2)
        ⟨hB1, hB2⟩,
      isOpen_interior_image n (hW1.inter hW2) (fun h ↦ Set.disjoint_left.1 hD1 hA1 h.1)
        (fun h ↦ Set.disjoint_left.1 hD2 hB1 h.2),
      Or.inr ⟨ptA, ⟨hA1, hA2⟩, copy_ptA m⟩, ⟨y, ⟨hy1, hy2⟩, by simp [copy, hyB]⟩, ?_⟩
    refine Set.disjoint_left.2 fun z hz1 ⟨w, hw, hwz⟩ ↦ ?_
    have hwA : w ≠ ptA := fun h ↦ Set.disjoint_left.1 hD1 hA1 (h ▸ hw.1)
    have hwB : w ≠ ptB := fun h ↦ Set.disjoint_left.1 hD2 hB1 (h ▸ hw.2)
    rcases hz1 with ⟨v, hv, hvz⟩ | ⟨u, hu, huz⟩
    · have heq := hvz.trans hwz.symm
      by_cases hvB : v = ptB
      · simp only [copy, hvB, hwB, ↓reduceDIte, glue] at heq
        exact hwA (congrArg Subtype.val (congrArg Prod.snd heq)).symm
      · simp only [copy, hvB, hwB, ↓reduceDIte] at heq
        have hvw : v = w := congrArg Subtype.val (congrArg Prod.snd heq)
        exact Set.disjoint_left.1 hD2 hv.1 (hvw ▸ hw.2)
    · have heq := huz.trans hwz.symm
      have huB : u ≠ ptB := fun h ↦ Set.disjoint_left.1 hD3 hu.2 (h ▸ hB2)
      simp only [copy, huB, hwB, ↓reduceDIte] at heq
      have huw : u = w := congrArg Subtype.val (congrArg Prod.snd heq)
      exact Set.disjoint_left.1 hD1 hu.1 (huw ▸ hw.1)
  · subst hyA
    obtain ⟨U1, W1, hU1, hW1, hA1, hx1, hD1⟩ := t2_separation (Ne.symm hxA)
    obtain ⟨V1, W2, hV1, hW2, hB1, hx2, hD2⟩ := t2_separation (Ne.symm hxB)
    obtain ⟨U2, V2, hU2, hV2, hA2, hB2, hD3⟩ := t2_separation ptA_ne_ptB
    let U := U1 ∩ U2
    let V := V1 ∩ V2
    let W := W1 ∩ W2
    refine ⟨copy m '' W, copy (n - 1) '' V ∪ copy n '' U,
      isOpen_interior_image m (hW1.inter hW2) (fun h ↦ Set.disjoint_left.1 hD1 hA1 h.1)
        (fun h ↦ Set.disjoint_left.1 hD2 hB1 h.2),
      isOpen_glue_nbhd n (hU1.inter hU2) (hV1.inter hV2) ⟨hA1, hA2⟩
        (fun h ↦ Set.disjoint_left.1 hD3 h.2 hB2) (fun h ↦ Set.disjoint_left.1 hD3 hA2 h.2)
        ⟨hB1, hB2⟩,
      ⟨x, ⟨hx1, hx2⟩, by simp [copy, hxB]⟩, Or.inr ⟨ptA, ⟨hA1, hA2⟩, copy_ptA n⟩, ?_⟩
    refine Set.disjoint_left.2 fun z ⟨w, hw, hwz⟩ hz2 ↦ ?_
    have hwA : w ≠ ptA := fun h ↦ Set.disjoint_left.1 hD1 hA1 (h ▸ hw.1)
    have hwB : w ≠ ptB := fun h ↦ Set.disjoint_left.1 hD2 hB1 (h ▸ hw.2)
    rcases hz2 with ⟨v, hv, hvz⟩ | ⟨u, hu, huz⟩
    · have heq := hvz.trans hwz.symm
      by_cases hvB : v = ptB
      · simp only [copy, hvB, hwB, ↓reduceDIte, glue] at heq
        exact hwA (congrArg Subtype.val (congrArg Prod.snd heq)).symm
      · simp only [copy, hvB, hwB, ↓reduceDIte] at heq
        have hvw : v = w := congrArg Subtype.val (congrArg Prod.snd heq)
        exact Set.disjoint_left.1 hD2 hv.1 (hvw ▸ hw.2)
    · have heq := huz.trans hwz.symm
      have huB : u ≠ ptB := fun h ↦ Set.disjoint_left.1 hD3 hu.2 (h ▸ hB2)
      simp only [copy, huB, hwB, ↓reduceDIte] at heq
      have huw : u = w := congrArg Subtype.val (congrArg Prod.snd heq)
      exact Set.disjoint_left.1 hD1 hu.1 (huw ▸ hw.1)
  · by_cases hmn : m = n
    · subst hmn
      have hxy : x ≠ y := fun h ↦ hpq (Prod.ext rfl (Subtype.ext h))
      obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation hxy
      let U' := U \ {ptA, ptB}
      let V' := V \ {ptA, ptB}
      have hclAB : IsClosed ({ptA, ptB} : Set RigidSquare) :=
        (isClosed_singleton).union isClosed_singleton
      refine ⟨copy m '' U', copy m '' V',
        isOpen_interior_image m (hU.sdiff hclAB) (fun h ↦ h.2 (Or.inl rfl))
          (fun h ↦ h.2 (Or.inr rfl)),
        isOpen_interior_image m (hV.sdiff hclAB) (fun h ↦ h.2 (Or.inl rfl))
          (fun h ↦ h.2 (Or.inr rfl)),
        ⟨x, ⟨hxU, by simp [hxA, hxB]⟩, by simp [copy, hxB]⟩,
        ⟨y, ⟨hyV, by simp [hyA, hyB]⟩, by simp [copy, hyB]⟩, ?_⟩
      refine Set.disjoint_left.2 ?_
      rintro _ ⟨u, hu, rfl⟩ ⟨v, hv, heq⟩
      exact Set.disjoint_left.1 hUV hu.1 ((copy_injective m heq.symm) ▸ hv.1)
    · have hclAB : IsClosed ({ptA, ptB} : Set RigidSquare) :=
        isClosed_singleton.union isClosed_singleton
      refine ⟨copy m '' ({ptA, ptB}ᶜ : Set RigidSquare), copy n '' ({ptA, ptB}ᶜ : Set RigidSquare),
        isOpen_interior_image m hclAB.isOpen_compl (fun h ↦ h (Or.inl rfl))
          (fun h ↦ h (Or.inr rfl)),
        isOpen_interior_image n hclAB.isOpen_compl (fun h ↦ h (Or.inl rfl))
          (fun h ↦ h (Or.inr rfl)),
        ⟨x, by simp [hxA, hxB], by simp [copy, hxB]⟩,
        ⟨y, by simp [hyA, hyB], by simp [copy, hyB]⟩, ?_⟩
      refine Set.disjoint_left.2 ?_
      rintro _ ⟨u, hu, rfl⟩ ⟨v, hv, heq⟩
      have huB : u ≠ ptB := fun h ↦ hu (Or.inr h)
      have hvB : v ≠ ptB := fun h ↦ hv (Or.inr h)
      simp only [copy, huB, hvB, ↓reduceDIte] at heq
      exact hmn (congrArg Prod.fst heq).symm

/-! ### The integer shift homeomorphism (infinite order) -/

/-- The `+1` shift homeomorphism `(m, x) ↦ (m + 1, x)`. -/
def shift : Point ≃ₜ Point where
  toFun p := (p.1 + 1, p.2)
  invFun p := (p.1 - 1, p.2)
  left_inv p := by ext <;> simp
  right_inv p := by ext <;> simp
  continuous_toFun := by
    rw [continuous_def]
    intro U hU m
    have hpre : copy m ⁻¹' ((fun p : Point ↦ (p.1 + 1, p.2)) ⁻¹' U) = copy (m + 1) ⁻¹' U := by
      ext x
      by_cases hx : x = ptB <;> simp [copy, glue, hx]
    rw [hpre]; exact hU (m + 1)
  continuous_invFun := by
    rw [continuous_def]
    intro U hU m
    have hpre : copy m ⁻¹' ((fun p : Point ↦ (p.1 - 1, p.2)) ⁻¹' U) = copy (m - 1) ⁻¹' U := by
      ext x
      by_cases hx : x = ptB
      · simp [copy, glue, hx]
      · simp [copy, hx]
    rw [hpre]; exact hU (m - 1)

/-- `Point` does not have a torsion homeomorphism group: `shift` has infinite order. -/
theorem not_torsionHomeomorphismGroup : ¬TorsionHomeomorphismGroup Point := by
  intro htor
  obtain ⟨n, hn, hpow⟩ := htor.out shift
  have hiter : ∀ k : ℕ, (shift : Point → Point)^[k] (glue 0) = glue k := by
    intro k
    induction k with
    | zero => rfl
    | succ k ih =>
      rw [Function.iterate_succ_apply', ih]
      simp [shift, glue]
  have h1 := congrFun hpow (glue 0)
  rw [hiter n] at h1
  have h2 := congrArg Prod.fst h1
  simp [glue] at h2
  omega

/-! ### Every homeomorphism is an integer shift (countability) -/

/-- Left half-chain `{p | p.1 < m}`. -/
private def leftHalf (m : ℤ) : Set Point := {p | p.1 < m}

/-- Right half-chain `{p | m ≤ p.1} \ {glue m}`. -/
private noncomputable def rightHalf (m : ℤ) : Set Point := {p | m ≤ p.1} \ {glue m}

private theorem isOpen_leftHalf (m : ℤ) : IsOpen (leftHalf m) := by
  intro k
  by_cases hk : k < m - 1
  · convert isOpen_univ; ext x
    by_cases hx : x = ptB <;> simp [copy, glue, leftHalf, hx] <;> omega
  · by_cases hkeq : k = m - 1
    · subst hkeq
      have hpre : copy (m - 1) ⁻¹' leftHalf m = ({ptB}ᶜ : Set RigidSquare) := by
        ext x; by_cases hx : x = ptB <;> simp [copy, glue, leftHalf, hx]
      rw [hpre]
      have : T2Space RigidSquare := RigidAttachment.t2Space
      exact isClosed_singleton.isOpen_compl
    · convert isOpen_empty; ext x
      by_cases hx : x = ptB <;> simp [copy, glue, leftHalf, hx] <;> omega

private theorem isOpen_rightHalf (m : ℤ) : IsOpen (rightHalf m) := by
  intro k
  by_cases hk : m < k
  · convert isOpen_univ; ext x
    by_cases hx : x = ptB
    · simp only [mem_preimage, copy, hx, ↓reduceDIte, rightHalf, mem_sdiff, mem_ofPred_eq,
        mem_singleton_iff, glue, mem_univ, iff_true]
      refine ⟨by omega, fun h ↦ by have := congrArg Prod.fst h; omega⟩
    · simp only [mem_preimage, copy, hx, ↓reduceDIte, rightHalf, mem_sdiff, mem_ofPred_eq,
        mem_singleton_iff, glue, mem_univ, iff_true]
      refine ⟨by omega, fun h ↦ by have := congrArg Prod.fst h; omega⟩
  · by_cases hkeq : k = m
    · rw [hkeq]
      have hpre : copy m ⁻¹' rightHalf m = ({ptA}ᶜ : Set RigidSquare) := by
        ext x
        by_cases hx : x = ptB
        · subst hx
          simp only [mem_preimage, copy_ptB, rightHalf, mem_sdiff, mem_ofPred_eq,
            mem_singleton_iff, glue, mem_compl_iff, ptA_ne_ptB.symm, not_false_eq_true, iff_true]
          exact ⟨by omega, fun h ↦ by have := congrArg Prod.fst h; omega⟩
        · simp [copy, rightHalf, glue, hx]
      rw [hpre]
      have : T2Space RigidSquare := RigidAttachment.t2Space
      exact isClosed_singleton.isOpen_compl
    · convert isOpen_empty; ext x
      by_cases hx : x = ptB
      · simp only [mem_preimage, copy, hx, ↓reduceDIte, rightHalf, mem_sdiff, mem_ofPred_eq,
          mem_singleton_iff, glue, mem_empty_iff_false, iff_false, not_and, not_not]
        intro hle; exact Prod.ext (by omega) rfl
      · simp only [mem_preimage, copy, hx, ↓reduceDIte, rightHalf, mem_sdiff, mem_ofPred_eq,
          mem_singleton_iff, glue, mem_empty_iff_false, iff_false, not_and, not_not]
        intro hle; omega

private theorem not_isCompact_leftHalf (m : ℤ) : ¬IsCompact (leftHalf m) := by
  intro hc
  let U : ℕ → Set Point := fun n ↦ rightHalf (m - (n : ℤ) - 1)
  have hUo : ∀ n, IsOpen (U n) := fun n ↦ isOpen_rightHalf _
  have hcov : leftHalf m ⊆ ⋃ n, U n := by
    intro p hp
    refine mem_iUnion.2 ⟨(m - p.1).toNat, ?_⟩
    have hlt : p.1 < m := hp
    have h1 : m - ((m - p.1).toNat : ℤ) = p.1 := by omega
    refine ⟨by change m - ((m - p.1).toNat : ℤ) - 1 ≤ p.1; omega, fun heq ↦ ?_⟩
    have := congrArg Prod.fst heq
    simp [glue] at this
    omega
  obtain ⟨t, ht⟩ := hc.elim_finite_subcover U hUo hcov
  let N : ℕ := t.sup id + 1
  have hmem : glue (m - (N : ℤ) - 1) ∈ leftHalf m := by
    change m - (N : ℤ) - 1 < m; omega
  obtain ⟨n, hn, hgn⟩ := mem_iUnion₂.1 (ht hmem)
  have hnle : n ≤ t.sup id := Finset.le_sup (f := id) hn
  have hge : m - (n : ℤ) - 1 ≤ m - (N : ℤ) - 1 := hgn.1
  omega

private theorem not_isCompact_rightHalf (m : ℤ) : ¬IsCompact (rightHalf m) := by
  intro hc
  let U : ℕ → Set Point := fun n ↦ leftHalf (m + (n : ℤ) + 1)
  have hUo : ∀ n, IsOpen (U n) := fun n ↦ isOpen_leftHalf _
  have hcov : rightHalf m ⊆ ⋃ n, U n := by
    intro p hp
    refine mem_iUnion.2 ⟨(p.1 - m).toNat, ?_⟩
    have hle : m ≤ p.1 := hp.1
    change p.1 < m + ((p.1 - m).toNat : ℤ) + 1
    omega
  obtain ⟨t, ht⟩ := hc.elim_finite_subcover U hUo hcov
  let N : ℕ := t.sup id + 1
  have hmem : glue (m + (N : ℤ) + 1) ∈ rightHalf m := by
    refine ⟨by change m ≤ m + (N : ℤ) + 1; omega, fun heq ↦ ?_⟩
    have := congrArg Prod.fst heq; simp [glue] at this; omega
  obtain ⟨n, hn, hgn⟩ := mem_iUnion₂.1 (ht hmem)
  have hnle : n ≤ t.sup id := Finset.le_sup (f := id) hn
  have hlt : m + (N : ℤ) + 1 < m + (n : ℤ) + 1 := hgn
  omega

/-- Topological invariant characterizing gluing points: `p` splits `Point \ {p}` into two
disjoint open sets whose closures are both non-compact. -/
private def IsCutIntoTwoNonCompact (p : Point) : Prop :=
  ∃ U V : Set Point, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧ U ∪ V = {p}ᶜ ∧
    ¬IsCompact (closure U) ∧ ¬IsCompact (closure V)

private theorem isCutIntoTwoNonCompact_glue (m : ℤ) : IsCutIntoTwoNonCompact (glue m) := by
  have hT2 : T2Space Point := t2Space
  refine ⟨leftHalf m, rightHalf m, isOpen_leftHalf m, isOpen_rightHalf m, ?_, ?_, ?_, ?_⟩
  · refine Set.disjoint_left.2 fun p h1 h2 ↦ ?_
    have : p.1 < m := h1; have : m ≤ p.1 := h2.1; omega
  · ext p
    simp only [mem_union, leftHalf, rightHalf, mem_sdiff, mem_ofPred_eq, mem_singleton_iff,
      mem_compl_iff]
    constructor
    · rintro (h | ⟨_, h⟩) rfl
      · simp [glue] at h
      · exact h rfl
    · intro hp
      by_cases h : p.1 < m
      · exact Or.inl h
      · exact Or.inr ⟨by omega, hp⟩
  · intro hc
    have hcl : IsClosed (insert (glue m) (leftHalf m)) := by
      have : (insert (glue m) (leftHalf m))ᶜ = rightHalf m := by
        ext p; simp only [mem_compl_iff, mem_insert_iff, leftHalf, rightHalf, mem_sdiff,
          mem_ofPred_eq, mem_singleton_iff]; constructor
        · intro h; refine ⟨?_, fun heq ↦ h (Or.inl heq)⟩
          have : ¬(p.1 < m) := fun hlt ↦ h (Or.inr hlt); omega
        · rintro ⟨hle, hne⟩ (rfl | hlt)
          · exact hne rfl
          · omega
      rw [← isOpen_compl_iff, this]; exact isOpen_rightHalf m
    have hsub : closure (leftHalf m) ⊆ insert (glue m) (leftHalf m) :=
      closure_minimal (subset_insert ..) hcl
    have hcov : closure (leftHalf m) ⊆ ⋃ n : ℕ, rightHalf (m - (n : ℤ) - 1) := by
      intro p hp
      rcases hsub hp with rfl | hp'
      · refine mem_iUnion.2 ⟨0, by change m - (0 : ℤ) - 1 ≤ m; omega, fun heq ↦ ?_⟩
        have := congrArg Prod.fst heq; simp [glue] at this; omega
      · refine mem_iUnion.2 ⟨(m - p.1).toNat, ?_⟩
        have hlt : p.1 < m := hp'
        refine ⟨by change m - ((m - p.1).toNat : ℤ) - 1 ≤ p.1; omega, fun heq ↦ ?_⟩
        have := congrArg Prod.fst heq; simp [glue] at this; omega
    obtain ⟨t, ht⟩ := hc.elim_finite_subcover (fun n : ℕ ↦ rightHalf (m - (n : ℤ) - 1))
      (fun n ↦ isOpen_rightHalf _) hcov
    let N : ℕ := t.sup id + 1
    have hmem : glue (m - (N : ℤ) - 1) ∈ closure (leftHalf m) :=
      subset_closure (by change m - (N : ℤ) - 1 < m; omega)
    obtain ⟨n, hn, hgn⟩ := mem_iUnion₂.1 (ht hmem)
    have hnle : n ≤ t.sup id := Finset.le_sup (f := id) hn
    have hge : m - (n : ℤ) - 1 ≤ m - (N : ℤ) - 1 := hgn.1
    omega
  · intro hc
    have hcl : IsClosed (insert (glue m) (rightHalf m)) := by
      have : (insert (glue m) (rightHalf m))ᶜ = leftHalf m := by
        ext p; simp only [mem_compl_iff, mem_insert_iff, leftHalf, rightHalf, mem_sdiff,
          mem_ofPred_eq, mem_singleton_iff]; constructor
        · intro h
          by_contra hge
          exact h (Or.inr ⟨by omega, fun heq ↦ h (Or.inl heq)⟩)
        · rintro hlt (rfl | ⟨hle, _⟩)
          · simp [glue] at hlt
          · omega
      rw [← isOpen_compl_iff, this]; exact isOpen_leftHalf m
    have hsub : closure (rightHalf m) ⊆ insert (glue m) (rightHalf m) :=
      closure_minimal (subset_insert ..) hcl
    have hcov : closure (rightHalf m) ⊆ ⋃ n : ℕ, leftHalf (m + (n : ℤ) + 1) := by
      intro p hp
      rcases hsub hp with rfl | hp'
      · exact mem_iUnion.2 ⟨0, by change m < m + (0 : ℤ) + 1; omega⟩
      · refine mem_iUnion.2 ⟨(p.1 - m).toNat, ?_⟩
        have hle : m ≤ p.1 := hp'.1
        change p.1 < m + ((p.1 - m).toNat : ℤ) + 1; omega
    obtain ⟨t, ht⟩ := hc.elim_finite_subcover (fun n : ℕ ↦ leftHalf (m + (n : ℤ) + 1))
      (fun n ↦ isOpen_leftHalf _) hcov
    let N : ℕ := t.sup id + 1
    have hmem : glue (m + (N : ℤ) + 1) ∈ closure (rightHalf m) :=
      subset_closure ⟨by change m ≤ m + (N : ℤ) + 1; omega, fun heq ↦ by
        have := congrArg Prod.fst heq; simp [glue] at this; omega⟩
    obtain ⟨n, hn, hgn⟩ := mem_iUnion₂.1 (ht hmem)
    have hnle : n ≤ t.sup id := Finset.le_sup (f := id) hn
    have hlt : m + (N : ℤ) + 1 < m + (n : ℤ) + 1 := hgn
    omega

private theorem isPreconnected_copy (m : ℤ) : IsPreconnected (copy m '' univ) := by
  have : ContractibleSpace RigidSquare := RigidSquare.contractibleSpace
  have : ConnectedSpace RigidSquare := inferInstance
  exact isPreconnected_univ.image _ (continuous_copy m).continuousOn

private theorem isPreconnected_leftClosed (m : ℤ) :
    IsPreconnected (insert (glue m) (leftHalf m)) := by
  let S (k : ℕ) : Set Point := ⋃ (i : Fin (k + 1)), copy (m - 1 - (i.val : ℤ)) '' univ
  have hS : ∀ k, IsPreconnected (S k) := by
    intro k
    induction k with
    | zero =>
      have : S 0 = copy (m - 1) '' univ := by
        ext p; simp [S]
      rw [this]; exact isPreconnected_copy (m - 1)
    | succ k ih =>
      have heq : S (k + 1) = S k ∪ copy (m - 1 - ((k + 1 : ℕ) : ℤ)) '' univ := by
        ext p
        simp only [S, mem_iUnion, mem_union]
        constructor
        · rintro ⟨i, hi⟩
          by_cases hlt : i.val < k + 1
          · exact Or.inl ⟨⟨i.val, hlt⟩, hi⟩
          · have : i.val = k + 1 := by omega
            exact Or.inr (this ▸ hi)
        · rintro (⟨i, hi⟩ | h)
          · exact ⟨⟨i.val, by omega⟩, hi⟩
          · exact ⟨⟨k + 1, by omega⟩, h⟩
      rw [heq]
      refine ih.union (glue (m - 1 - (k : ℤ))) ?_ ?_ (isPreconnected_copy _)
      · exact mem_iUnion.2 ⟨⟨k, by omega⟩, ptA, mem_univ _, copy_ptA _⟩
      · refine ⟨ptB, mem_univ _, ?_⟩
        rw [copy_ptB]; congr 1; omega
  have hunion : insert (glue m) (leftHalf m) = ⋃ k : ℕ, S k := by
    ext p
    simp only [mem_insert_iff, leftHalf, mem_ofPred_eq, mem_iUnion, S]
    constructor
    · rintro (rfl | hp)
      · exact ⟨0, ⟨0, by omega⟩, ptB, mem_univ _, by rw [copy_ptB]; simp⟩
      · refine ⟨(m - 1 - p.1).toNat, ⟨(m - 1 - p.1).toNat, by omega⟩, p.2.val, mem_univ _, ?_⟩
        have h1 : m - 1 - ((m - 1 - p.1).toNat : ℤ) = p.1 := by omega
        rw [h1]; simp [copy, p.2.property]
    · rintro ⟨k, i, x, -, rfl⟩
      by_cases hx : x = ptB
      · subst hx; rw [copy_ptB]
        by_cases hi0 : i.val = 0
        · left; rw [hi0]; simp
        · right; change m - 1 - (i.val : ℤ) + 1 < m; omega
      · right; simp only [copy, hx, ↓reduceDIte]; omega
  rw [hunion, ← sUnion_range]
  exact isPreconnected_sUnion (glue m) _
    (by
      rintro _ ⟨k, rfl⟩
      exact mem_iUnion.2 ⟨⟨0, by omega⟩, ptB, mem_univ _, by rw [copy_ptB]; simp⟩)
    (by rintro _ ⟨k, rfl⟩; exact hS k)

private theorem isPreconnected_rightClosed (m : ℤ) :
    IsPreconnected (insert (glue m) (rightHalf m)) := by
  let S (k : ℕ) : Set Point := ⋃ (i : Fin (k + 1)), copy (m + (i.val : ℤ)) '' univ
  have hS : ∀ k, IsPreconnected (S k) := by
    intro k
    induction k with
    | zero =>
      have : S 0 = copy m '' univ := by ext p; simp [S]
      rw [this]; exact isPreconnected_copy m
    | succ k ih =>
      have heq : S (k + 1) = S k ∪ copy (m + ((k + 1 : ℕ) : ℤ)) '' univ := by
        ext p
        simp only [S, mem_iUnion, mem_union]
        constructor
        · rintro ⟨i, hi⟩
          by_cases hlt : i.val < k + 1
          · exact Or.inl ⟨⟨i.val, hlt⟩, hi⟩
          · have : i.val = k + 1 := by omega
            exact Or.inr (this ▸ hi)
        · rintro (⟨i, hi⟩ | h)
          · exact ⟨⟨i.val, by omega⟩, hi⟩
          · exact ⟨⟨k + 1, by omega⟩, h⟩
      rw [heq]
      refine ih.union (glue (m + (k : ℤ) + 1)) ?_ ?_ (isPreconnected_copy _)
      · exact mem_iUnion.2 ⟨⟨k, by omega⟩, ptB, mem_univ _, copy_ptB _⟩
      · refine ⟨ptA, mem_univ _, ?_⟩
        rw [copy_ptA]; congr 1; omega
  have hunion : insert (glue m) (rightHalf m) = ⋃ k : ℕ, S k := by
    ext p
    simp only [mem_insert_iff, rightHalf, mem_sdiff, mem_ofPred_eq, mem_singleton_iff,
      mem_iUnion, S]
    constructor
    · rintro (rfl | ⟨hp, _⟩)
      · exact ⟨0, ⟨0, by omega⟩, ptA, mem_univ _, by rw [copy_ptA]; simp⟩
      · refine ⟨(p.1 - m).toNat, ⟨(p.1 - m).toNat, by omega⟩, p.2.val, mem_univ _, ?_⟩
        have h1 : m + ((p.1 - m).toNat : ℤ) = p.1 := by omega
        rw [h1]; simp [copy, p.2.property]
    · rintro ⟨k, i, x, -, rfl⟩
      by_cases hx : x = ptB
      · subst hx; rw [copy_ptB]
        right; refine ⟨by change m ≤ m + (i.val : ℤ) + 1; omega, fun heq ↦ ?_⟩
        have := congrArg Prod.fst heq; simp [glue] at this; omega
      · by_cases h0 : i.val = 0 ∧ x = ptA
        · left; rw [h0.1, h0.2, copy_ptA]; simp
        · right
          simp only [copy, hx, ↓reduceDIte]
          refine ⟨by omega, fun heq ↦ h0 ⟨?_, ?_⟩⟩
          · have hfst : m + (i.val : ℤ) = m := congrArg Prod.fst heq
            omega
          · exact congrArg Subtype.val (congrArg Prod.snd heq)
  rw [hunion, ← sUnion_range]
  exact isPreconnected_sUnion (glue m) _
    (by
      rintro _ ⟨k, rfl⟩
      exact mem_iUnion.2 ⟨⟨0, by omega⟩, ptA, mem_univ _, by rw [copy_ptA]; simp⟩)
    (by rintro _ ⟨k, rfl⟩; exact hS k)

private theorem not_isCutIntoTwoNonCompact_of_ne_glue {m : ℤ} {x : RigidSquare}
    (hxA : x ≠ ptA) (hxB : x ≠ ptB) : ¬IsCutIntoTwoNonCompact (copy m x) := by
  rintro ⟨U, V, hUo, hVo, hUV, hcov, hUn, hVn⟩
  let baseIncl : I × I → RigidSquare := RigidAttachment.baseIncl
  have hbase_cont : Continuous baseIncl :=
    (continuous_id.prodMk continuous_const).subtype_mk _
  let B : Set RigidSquare := range baseIncl \ {x}
  have hBconn : IsPreconnected B := by
    by_cases hxbase : x ∈ range baseIncl
    · obtain ⟨q, rfl⟩ := hxbase
      have himg : baseIncl '' ({q}ᶜ : Set (I × I)) = B := by
        ext y
        simp only [B, mem_image, mem_compl_iff, mem_singleton_iff, mem_sdiff, mem_range]
        constructor
        · rintro ⟨r, hrq, rfl⟩
          exact ⟨⟨r, rfl⟩, fun h ↦ hrq (congrArg RigidAttachment.baseRetract h)⟩
        · rintro ⟨⟨r, rfl⟩, hne⟩
          exact ⟨r, fun h ↦ hne (h ▸ rfl), rfl⟩
      rw [← himg]
      exact (RigidCompactCombAttachment.preconnected_punctured_product q).image _
        hbase_cont.continuousOn
    · have : B = range baseIncl := sdiff_singleton_eq_self hxbase
      rw [this]
      exact isPreconnected_range hbase_cont
  have hA_B : ptA ∈ B := ⟨⟨(0, 0), rfl⟩, hxA.symm⟩
  have hB_B : ptB ∈ B := ⟨⟨(1, 1), rfl⟩, hxB.symm⟩
  let C : Set Point :=
    (insert (glue m) (leftHalf m) ∪ copy m '' B) ∪ insert (glue (m + 1)) (rightHalf (m + 1))
  have hCconn : IsPreconnected C := by
    have h1 : IsPreconnected (insert (glue m) (leftHalf m) ∪ copy m '' B) :=
      (isPreconnected_leftClosed m).union (glue m) (mem_insert ..)
        ⟨ptA, hA_B, copy_ptA m⟩ (hBconn.image _ (continuous_copy m).continuousOn)
    exact h1.union (glue (m + 1)) (Or.inr ⟨ptB, hB_B, copy_ptB m⟩) (mem_insert ..)
      (isPreconnected_rightClosed (m + 1))
  have hCsub : C ⊆ {copy m x}ᶜ := by
    rintro p ((hp | ⟨y, hy, rfl⟩) | hp) heq
    · rcases hp with rfl | hp
      · exact hxA (copy_injective m ((copy_ptA m).trans heq)).symm
      · simp only [copy, hxB, ↓reduceDIte] at heq
        have : p.1 = m := congrArg Prod.fst heq
        have : p.1 < m := hp
        omega
    · exact hy.2 (copy_injective m heq)
    · rcases hp with rfl | hp
      · exact hxB (copy_injective m ((copy_ptB m).trans heq)).symm
      · simp only [copy, hxB, ↓reduceDIte] at heq
        have : p.1 = m := congrArg Prod.fst heq
        have : m + 1 ≤ p.1 := hp.1
        omega
  have hcomp_sub : Cᶜ ⊆ copy m '' univ := by
    intro p hp
    have h1 : ¬(p.1 < m) := fun hlt ↦ hp (Or.inl (Or.inl (Or.inr hlt)))
    have h2 : ¬(m + 1 ≤ p.1) := fun hge ↦ by
      by_cases hgl : p = glue (m + 1)
      · exact hp (Or.inr (Or.inl hgl))
      · exact hp (Or.inr (Or.inr ⟨hge, hgl⟩))
    have hpm : p.1 = m := by omega
    refine ⟨p.2.val, mem_univ _, ?_⟩
    simp only [copy, p.2.property, ↓reduceDIte]
    exact Prod.ext hpm.symm rfl
  have : T2Space Point := t2Space
  have : CompactSpace RigidSquare := RigidSquare.compactSpace
  have hcopy_comp : IsCompact (copy m '' univ) := isCompact_univ.image (continuous_copy m)
  have hcopy_closed : IsClosed (copy m '' univ) := hcopy_comp.isClosed
  have hCU_or_CV : C ⊆ U ∨ C ⊆ V := by
    by_cases hCU : (C ∩ U).Nonempty
    · by_cases hCV : (C ∩ V).Nonempty
      · obtain ⟨z, -, hzU, hzV⟩ := hCconn U V hUo hVo (hCsub.trans hcov.symm.subset) hCU hCV
        exact absurd hzV (Set.disjoint_left.1 hUV hzU)
      · left; intro z hz
        rcases (hCsub.trans hcov.symm.subset) hz with hzU | hzV
        · exact hzU
        · exact absurd ⟨z, hz, hzV⟩ hCV
    · right; intro z hz
      rcases (hCsub.trans hcov.symm.subset) hz with hzU | hzV
      · exact absurd ⟨z, hz, hzU⟩ hCU
      · exact hzV
  rcases hCU_or_CV with hCU | hCV
  · apply hVn
    have hVsub : V ⊆ copy m '' univ := fun p hpV ↦ hcomp_sub fun hpC ↦
      Set.disjoint_left.1 hUV (hCU hpC) hpV
    exact hcopy_comp.of_isClosed_subset isClosed_closure (closure_minimal hVsub hcopy_closed)
  · apply hUn
    have hUsub : U ⊆ copy m '' univ := fun p hpU ↦ hcomp_sub fun hpC ↦
      Set.disjoint_left.1 hUV hpU (hCV hpC)
    exact hcopy_comp.of_isClosed_subset isClosed_closure (closure_minimal hUsub hcopy_closed)

private theorem isCutIntoTwoNonCompact_iff (p : Point) :
    IsCutIntoTwoNonCompact p ↔ ∃ m : ℤ, p = glue m := by
  constructor
  · intro hcut
    rcases p with ⟨m, ⟨x, hxB⟩⟩
    by_cases hxA : x = ptA
    · exact ⟨m, Prod.ext rfl (Subtype.ext hxA)⟩
    · exfalso
      have hcopy : copy m x = (m, ⟨x, hxB⟩) := by simp [copy, hxB]
      exact not_isCutIntoTwoNonCompact_of_ne_glue hxA hxB (hcopy ▸ hcut)
  · rintro ⟨m, rfl⟩
    exact isCutIntoTwoNonCompact_glue m

private theorem homeomorph_glue (h : Point ≃ₜ Point) (m : ℤ) :
    ∃ n : ℤ, h (glue m) = glue n := by
  refine (isCutIntoTwoNonCompact_iff (h (glue m))).1 ?_
  obtain ⟨U, V, hUo, hVo, hUV, hcov, hUn, hVn⟩ := isCutIntoTwoNonCompact_glue m
  refine ⟨h '' U, h '' V, h.isOpenMap U hUo, h.isOpenMap V hVo, ?_, ?_, ?_, ?_⟩
  · refine Set.disjoint_left.2 ?_
    rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, heq⟩
    exact Set.disjoint_left.1 hUV ha (h.injective heq ▸ hb)
  · ext p
    simp only [mem_union, mem_image, mem_compl_iff, mem_singleton_iff]
    constructor
    · rintro (⟨a, ha, rfl⟩ | ⟨a, ha, rfl⟩) heq
      · have hmem : a ∈ ({glue m}ᶜ : Set Point) := hcov ▸ Or.inl ha
        exact hmem (h.injective heq)
      · have hmem : a ∈ ({glue m}ᶜ : Set Point) := hcov ▸ Or.inr ha
        exact hmem (h.injective heq)
    · intro hp
      have hmem : h.symm p ∈ U ∪ V := by
        rw [hcov]; intro heq; exact hp (by rw [← heq, h.apply_symm_apply])
      rcases hmem with hU | hV
      · exact Or.inl ⟨h.symm p, hU, h.apply_symm_apply p⟩
      · exact Or.inr ⟨h.symm p, hV, h.apply_symm_apply p⟩
  · intro hc
    have hcl : h '' closure U = closure (h '' U) := h.image_closure U
    rw [← hcl] at hc
    have hsub : closure U = h.symm '' (h '' closure U) := by
      ext p; constructor
      · intro hp; exact ⟨h p, ⟨p, hp, rfl⟩, h.symm_apply_apply p⟩
      · rintro ⟨_, ⟨q, hq, rfl⟩, rfl⟩; simpa using hq
    exact hUn (hsub ▸ hc.image h.symm.continuous)
  · intro hc
    have hcl : h '' closure V = closure (h '' V) := h.image_closure V
    rw [← hcl] at hc
    have hsub : closure V = h.symm '' (h '' closure V) := by
      ext p; constructor
      · intro hp; exact ⟨h p, ⟨p, hp, rfl⟩, h.symm_apply_apply p⟩
      · rintro ⟨_, ⟨q, hq, rfl⟩, rfl⟩; simpa using hq
    exact hVn (hsub ▸ hc.image h.symm.continuous)

private theorem isPreconnected_rigidSquare_diff_AB :
    IsPreconnected (({ptA, ptB}ᶜ : Set RigidSquare)) := by
  let baseIncl : I × I → RigidSquare := RigidAttachment.baseIncl
  have hbase_cont : Continuous baseIncl := (continuous_id.prodMk continuous_const).subtype_mk _
  let B0 : Set (I × I) := ({((0 : I), (0 : I)), ((1 : I), (1 : I))}ᶜ : Set (I × I))
  have hB0 : IsPreconnected B0 := by
    let p0 : I × I := (0, 1)
    have hp0 : p0 ∈ B0 := by
      simp [B0, p0]
    refine isPreconnected_of_forall p0 fun q hq ↦ ?_
    by_cases hq1 : q.1 = 0
    · -- Segment `{0} × I` minus `(0, 0)`: `q.2 > 0`
      have hq2 : q.2 ≠ 0 := fun h ↦ hq (Or.inl (Prod.ext hq1 h))
      let S : Set (I × I) := ({0} : Set I) ×ˢ ({0}ᶜ : Set I)
      refine ⟨S, ?_, ⟨rfl, one_ne_zero⟩, ⟨hq1, hq2⟩, ?_⟩
      · rintro ⟨a, b⟩ ⟨rfl, hb⟩ (h | h)
        · exact hb (congrArg Prod.snd h)
        · exact zero_ne_one (congrArg Prod.fst h)
      · have hI : IsPreconnected ({0}ᶜ : Set I) := by
          have : ({0}ᶜ : Set I) = Set.Ioi (0 : I) := by
            ext t; simp [lt_iff_le_and_ne, eq_comm]
          rw [this]; exact isPreconnected_Ioi
        exact isPreconnected_singleton.prod hI
    · -- Connect `p0 = (0, 1)` to `(q.1, 1)` along `I × {1}` (if `q.1 ≠ 1`), or to `(q.1, q.2)` via
      -- `{q.1} × I` minus `(1, 1)`
      by_cases hq1' : q.1 = 1
      · have hq2 : q.2 ≠ 1 := fun h ↦ hq (Or.inr (Prod.ext hq1' h))
        let S1 : Set (I × I) := ({0} : Set I) ×ˢ ({0}ᶜ : Set I)
        let S2 : Set (I × I) := (univ : Set I) ×ˢ ({q.2} : Set I)
        -- If `q.2 = 0`, connect `(0, 1) → (1/2, 1) → (1/2, 0) → (1, 0)`!
        let mid : I := ⟨1 / 2, by norm_num, by norm_num⟩
        have hmid0 : mid ≠ 0 := by intro h; have := congrArg Subtype.val h; norm_num [mid] at this
        have hmid1 : mid ≠ 1 := by intro h; have := congrArg Subtype.val h; norm_num [mid] at this
        let T1 : Set (I × I) := ({1}ᶜ : Set I) ×ˢ ({1} : Set I)
        let T2 : Set (I × I) := ({mid} : Set I) ×ˢ univ
        let T3 : Set (I × I) := ({0}ᶜ : Set I) ×ˢ ({q.2} : Set I)
        have hI0 : IsPreconnected ({0}ᶜ : Set I) := by
          have : ({0}ᶜ : Set I) = Set.Ioi (0 : I) := by
            ext t; simp [lt_iff_le_and_ne, eq_comm]
          rw [this]; exact isPreconnected_Ioi
        have hI1 : IsPreconnected ({1}ᶜ : Set I) := by
          have : ({1}ᶜ : Set I) = Set.Iio (1 : I) := by
            ext t
            simp only [mem_compl_iff, mem_singleton_iff, mem_Iio, lt_iff_le_and_ne]
            exact ⟨fun h ↦ ⟨t.property.2, h⟩, fun h ↦ h.2⟩
          rw [this]; exact isPreconnected_Iio
        have hT12 : IsPreconnected (T1 ∪ T2) :=
          (hI1.prod isPreconnected_singleton).union (mid, 1) ⟨hmid1, rfl⟩ ⟨rfl, trivial⟩
            (isPreconnected_singleton.prod isPreconnected_univ)
        have hT123 : IsPreconnected ((T1 ∪ T2) ∪ T3) :=
          hT12.union (mid, q.2) (Or.inr ⟨rfl, trivial⟩) ⟨hmid0, rfl⟩
            (hI0.prod isPreconnected_singleton)
        refine ⟨(T1 ∪ T2) ∪ T3, ?_, Or.inl (Or.inl ⟨zero_ne_one, rfl⟩),
          Or.inr ⟨hq1, rfl⟩, hT123⟩
        rintro ⟨a, b⟩ ((⟨ha1, rfl⟩ | ⟨rfl, -⟩) | ⟨ha0, rfl⟩) (h | h)
        · exact zero_ne_one (congrArg Prod.snd h).symm
        · exact ha1 (congrArg Prod.fst h)
        · exact hmid0 (congrArg Prod.fst h)
        · exact hmid1 (congrArg Prod.fst h)
        · exact ha0 (congrArg Prod.fst h)
        · exact hq2 (congrArg Prod.snd h)
      · let T1 : Set (I × I) := ({1}ᶜ : Set I) ×ˢ ({1} : Set I)
        let T2 : Set (I × I) := ({q.1} : Set I) ×ˢ univ
        have hI1 : IsPreconnected ({1}ᶜ : Set I) := by
          have : ({1}ᶜ : Set I) = Set.Iio (1 : I) := by
            ext t
            simp only [mem_compl_iff, mem_singleton_iff, mem_Iio, lt_iff_le_and_ne]
            exact ⟨fun h ↦ ⟨t.property.2, h⟩, fun h ↦ h.2⟩
          rw [this]; exact isPreconnected_Iio
        refine ⟨T1 ∪ T2, ?_, Or.inl ⟨zero_ne_one, rfl⟩, Or.inr ⟨rfl, trivial⟩,
          (hI1.prod isPreconnected_singleton).union (q.1, 1) ⟨hq1', rfl⟩ ⟨rfl, trivial⟩
            (isPreconnected_singleton.prod isPreconnected_univ)⟩
        rintro ⟨a, b⟩ (⟨ha1, rfl⟩ | ⟨rfl, -⟩) (h | h)
        · exact zero_ne_one (congrArg Prod.snd h).symm
        · exact ha1 (congrArg Prod.fst h)
        · exact hq1 (congrArg Prod.fst h)
        · exact hq1' (congrArg Prod.fst h)
  have hB0_sub : baseIncl '' B0 ⊆ ({ptA, ptB}ᶜ : Set RigidSquare) := by
    rintro _ ⟨q, hq, rfl⟩ (h | h)
    · exact hq (Or.inl (congrArg RigidAttachment.baseRetract h))
    · exact hq (Or.inr (congrArg RigidAttachment.baseRetract h))
  have hB0_img : IsPreconnected (baseIncl '' B0) := hB0.image _ hbase_cont.continuousOn
  -- Every point of `RigidSquare \ {ptA, ptB}` either lies in `baseIncl '' B0` or in the `n`-th
  -- attached `RigidSubtree n` rooted at `baseIncl (squareDenseSeq n) ∈ baseIncl '' B0`.
  have hcover : ({ptA, ptB}ᶜ : Set RigidSquare) =
      baseIncl '' B0 ∪ ⋃ n : ℕ, (fun z : RigidSubtree n ↦
        (⟨(RigidAttachmentsConstruction.squareDenseSeq n, z.val),
          Or.inr ⟨n, rfl, z.property⟩⟩ : RigidSquare)) '' univ := by
    ext x
    simp only [mem_compl_iff, mem_insert_iff, mem_singleton_iff, mem_union, mem_image, mem_iUnion,
      mem_univ, true_and]
    constructor
    · intro hx
      rcases x.property with h0 | ⟨n, h1, hsub⟩
      · left
        refine ⟨x.val.1, ?_, Subtype.ext (Prod.ext rfl h0.symm)⟩
        rintro (h | h)
        · exact hx (Or.inl (Subtype.ext (Prod.ext h h0)))
        · exact hx (Or.inr (Subtype.ext (Prod.ext h h0)))
      · right
        exact ⟨n, ⟨x.val.2, hsub⟩, Subtype.ext (Prod.ext h1.symm rfl)⟩
    · rintro (⟨q, hq, rfl⟩ | ⟨n, z, rfl⟩)
      · exact hB0_sub ⟨q, hq, rfl⟩
      · rintro (h | h)
        · have h1 : RigidDendriteConstruction.dyadic (Nat.unpair n).1 = 0 :=
            congrArg (fun p : RigidSquare ↦ (p.val.1.1 : ℝ)) h
          have hpos := RigidAttachmentsConstruction.dyadic_pos (Nat.unpair n).1
          linarith
        · have h1 : RigidDendriteConstruction.dyadic (Nat.unpair n).1 = 1 :=
            congrArg (fun p : RigidSquare ↦ (p.val.1.1 : ℝ)) h
          have hlt := RigidAttachmentsConstruction.dyadic_lt_one (Nat.unpair n).1
          linarith
  rw [hcover]
  have htree : ∀ n : ℕ, IsPreconnected ((fun z : RigidSubtree n ↦
      (⟨(RigidAttachmentsConstruction.squareDenseSeq n, z.val),
        Or.inr ⟨n, rfl, z.property⟩⟩ : RigidSquare)) '' univ) := fun n ↦
    isPreconnected_univ.image _
      ((continuous_const.prodMk continuous_subtypeVal).subtype_mk _).continuousOn
  have hbase_mem : ∀ n : ℕ,
      baseIncl (RigidAttachmentsConstruction.squareDenseSeq n) ∈ baseIncl '' B0 := fun n ↦ by
    refine ⟨RigidAttachmentsConstruction.squareDenseSeq n, ?_, rfl⟩
    rintro (h | h)
    · have h1 : RigidDendriteConstruction.dyadic (Nat.unpair n).1 = 0 :=
        congrArg (fun p : I × I ↦ (p.1 : ℝ)) h
      have hpos := RigidAttachmentsConstruction.dyadic_pos (Nat.unpair n).1
      linarith
    · have h1 : RigidDendriteConstruction.dyadic (Nat.unpair n).1 = 1 :=
        congrArg (fun p : I × I ↦ (p.1 : ℝ)) h
      have hlt := RigidAttachmentsConstruction.dyadic_lt_one (Nat.unpair n).1
      linarith
  have hmeet : ∀ n : ℕ, baseIncl (RigidAttachmentsConstruction.squareDenseSeq n) ∈
      (fun z : RigidSubtree n ↦ (⟨(RigidAttachmentsConstruction.squareDenseSeq n, z.val),
        Or.inr ⟨n, rfl, z.property⟩⟩ : RigidSquare)) '' univ := fun n ↦
    ⟨RigidSubtree.root n, mem_univ _, rfl⟩
  have hstep : ∀ n : ℕ, IsPreconnected (baseIncl '' B0 ∪
      (fun z : RigidSubtree n ↦ (⟨(RigidAttachmentsConstruction.squareDenseSeq n, z.val),
        Or.inr ⟨n, rfl, z.property⟩⟩ : RigidSquare)) '' univ) := fun n ↦
    hB0_img.union _ (hbase_mem n) (hmeet n) (htree n)
  have hun : baseIncl '' B0 ∪ ⋃ n : ℕ, (fun z : RigidSubtree n ↦
      (⟨(RigidAttachmentsConstruction.squareDenseSeq n, z.val),
        Or.inr ⟨n, rfl, z.property⟩⟩ : RigidSquare)) '' univ =
      ⋃ n : ℕ, (baseIncl '' B0 ∪ (fun z : RigidSubtree n ↦
        (⟨(RigidAttachmentsConstruction.squareDenseSeq n, z.val),
          Or.inr ⟨n, rfl, z.property⟩⟩ : RigidSquare)) '' univ) := by
    ext x
    simp only [mem_union, mem_iUnion]
    exact ⟨fun hx ↦ hx.elim (fun h ↦ ⟨0, Or.inl h⟩) (fun ⟨i, hi⟩ ↦ ⟨i, Or.inr hi⟩),
      fun ⟨i, hi⟩ ↦ hi.elim Or.inl (fun h ↦ Or.inr ⟨i, h⟩)⟩
  rw [hun, ← sUnion_range]
  exact isPreconnected_sUnion (baseIncl (0, 1)) _
    (by rintro _ ⟨n, rfl⟩; exact Or.inl ⟨(0, 1), by simp [B0], rfl⟩)
    (by rintro _ ⟨n, rfl⟩; exact hstep n)

private theorem isClosedEmbedding_copy (m : ℤ) : IsClosedEmbedding (copy m) := by
  have : CompactSpace RigidSquare := RigidSquare.compactSpace
  have : T2Space Point := t2Space
  exact (continuous_copy m).isClosedEmbedding (copy_injective m)

private theorem closure_copy_interior (m : ℤ) :
    closure (copy m '' ({ptA, ptB}ᶜ : Set RigidSquare)) = copy m '' univ := by
  have hT2 : T2Space RigidSquare := RigidAttachment.t2Space
  have hdense : Dense ({ptA, ptB}ᶜ : Set RigidSquare) := by
    rw [dense_iff_inter_open]
    intro U hUo ⟨x, hxU⟩
    by_cases hx : x ∈ ({ptA, ptB}ᶜ : Set RigidSquare)
    · exact ⟨x, hxU, hx⟩
    · have : ContractibleSpace RigidSquare := RigidSquare.contractibleSpace
      have : ConnectedSpace RigidSquare := inferInstance
      have : Nontrivial RigidSquare := ⟨⟨ptA, ptB, ptA_ne_ptB⟩⟩
      -- Every nonempty open set in a connected T1 nontrivial space is infinite.
      have hinf : U.Infinite := by
        intro hfin
        have hcl : IsClosed U := hfin.isClosed
        have hclop : IsClopen U := ⟨hcl, hUo⟩
        have huniv := hclop.eq_univ ⟨x, hxU⟩
        have hfin_u : (univ : Set RigidSquare).Finite := huniv ▸ hfin
        have : Finite RigidSquare := Set.finite_univ_iff.mp hfin_u
        have hinf_I : Infinite I := Set.infinite_coe_iff.mpr (Set.Icc_infinite zero_lt_one)
        have hinf_R : Infinite RigidSquare :=
          Infinite.of_injective (fun t : I ↦ RigidAttachment.baseIncl ((0 : I), t))
            (fun a b h ↦ congrArg (fun p : RigidSquare ↦ (RigidAttachment.baseRetract p).2) h)
        exact not_finite RigidSquare
      obtain ⟨y, hyU, hyAB⟩ := (hinf.sdiff (Set.toFinite ({ptA, ptB} : Set RigidSquare))).nonempty
      exact ⟨y, hyU, hyAB⟩
  have hcl : closure ({ptA, ptB}ᶜ : Set RigidSquare) = univ := hdense.closure_eq
  rw [(isClosedEmbedding_copy m).closure_image_eq, hcl]

private theorem homeomorph_is_shift (h : Point ≃ₜ Point) :
    ∃ k : ℤ, ∀ p : Point, h p = (p.1 + k, p.2) := by
  have hT2 : T2Space RigidSquare := RigidAttachment.t2Space
  have hclAB : IsClosed ({ptA, ptB} : Set RigidSquare) :=
    isClosed_singleton.union isClosed_singleton
  have hcopy_action : ∀ m : ℤ, ∃ σm : ℤ, ∀ x : RigidSquare, h (copy m x) = copy σm x := by
    intro m
    let mid : RigidSquare := RigidAttachment.baseIncl ((0 : I), (1 : I))
    have hmidA : mid ≠ ptA := fun h ↦
      one_ne_zero (congrArg (fun p : RigidSquare ↦ (RigidAttachment.baseRetract p).2) h)
    have hmidB : mid ≠ ptB := fun h ↦
      zero_ne_one (congrArg (fun p : RigidSquare ↦ (RigidAttachment.baseRetract p).1) h)
    have hmid_not_glue : ∀ k : ℤ, h (copy m mid) ≠ glue k := by
      intro k heq
      obtain ⟨l, hl⟩ := homeomorph_glue h.symm k
      have h1 : copy m mid = glue l := by
        have := congrArg h.symm heq; rwa [h.symm_apply_apply, hl] at this
      exact not_isCutIntoTwoNonCompact_of_ne_glue hmidA hmidB
        (h1 ▸ isCutIntoTwoNonCompact_glue l)
    rcases hval : h (copy m mid) with ⟨σm, ⟨y0, hy0B⟩⟩
    have hy0A : y0 ≠ ptA := fun heq ↦
      hmid_not_glue σm (hval.trans (Prod.ext rfl (Subtype.ext heq)))
    have himg_sub : h '' (copy m '' ({ptA, ptB}ᶜ : Set RigidSquare)) ⊆
        copy σm '' ({ptA, ptB}ᶜ : Set RigidSquare) := by
      have hconn : IsPreconnected (h '' (copy m '' ({ptA, ptB}ᶜ : Set RigidSquare))) :=
        (isPreconnected_rigidSquare_diff_AB.image _ (continuous_copy m).continuousOn).image _
          h.continuous.continuousOn
      let W : Set Point := copy σm '' ({ptA, ptB}ᶜ : Set RigidSquare)
      have hWo : IsOpen W := isOpen_interior_image σm hclAB.isOpen_compl
        (fun h ↦ h (Or.inl rfl)) (fun h ↦ h (Or.inr rfl))
      have hWcompl : IsOpen
          (⋃ k : ℤ, if k = σm then ∅ else copy k '' ({ptA, ptB}ᶜ : Set RigidSquare)) :=
        isOpen_iUnion fun k ↦ by
          split_ifs
          · exact isOpen_empty
          · exact isOpen_interior_image k hclAB.isOpen_compl
              (fun h ↦ h (Or.inl rfl)) (fun h ↦ h (Or.inr rfl))
      have hsub_union : h '' (copy m '' ({ptA, ptB}ᶜ : Set RigidSquare)) ⊆
          W ∪ ⋃ k : ℤ, if k = σm then ∅ else copy k '' ({ptA, ptB}ᶜ : Set RigidSquare) := by
        rintro _ ⟨_, ⟨x, hxAB, rfl⟩, rfl⟩
        rcases hp : h (copy m x) with ⟨k, ⟨z, hzB⟩⟩
        have hzA : z ≠ ptA := by
          intro hA
          have hgl : h (copy m x) = glue k := hp.trans (Prod.ext rfl (Subtype.ext hA))
          obtain ⟨l, hl⟩ := homeomorph_glue h.symm k
          have h1 : copy m x = glue l := by
            have := congrArg h.symm hgl; rwa [h.symm_apply_apply, hl] at this
          exact not_isCutIntoTwoNonCompact_of_ne_glue (fun h ↦ hxAB (Or.inl h))
            (fun h ↦ hxAB (Or.inr h)) (h1 ▸ isCutIntoTwoNonCompact_glue l)
        have hzmem : (k, ⟨z, hzB⟩) ∈ copy k '' ({ptA, ptB}ᶜ : Set RigidSquare) :=
          ⟨z, by simp [hzA, hzB], by simp [copy, hzB]⟩
        by_cases hk : k = σm
        · subst hk; exact Or.inl hzmem
        · exact Or.inr (mem_iUnion.2 ⟨k, by simp [hk, hzmem]⟩)
      have hdisj : Disjoint W
          (⋃ k : ℤ, if k = σm then ∅ else copy k '' ({ptA, ptB}ᶜ : Set RigidSquare)) := by
        refine Set.disjoint_left.2 fun p hpW hpO ↦ ?_
        obtain ⟨u, huAB, rfl⟩ := hpW
        obtain ⟨k, hk⟩ := mem_iUnion.1 hpO
        by_cases hkeq : k = σm
        · simp [hkeq] at hk
        · simp only [hkeq, ↓reduceIte] at hk
          obtain ⟨v, hvAB, heq⟩ := hk
          have huB : u ≠ ptB := fun h ↦ huAB (Or.inr h)
          have hvB : v ≠ ptB := fun h ↦ hvAB (Or.inr h)
          simp only [copy, huB, hvB, ↓reduceDIte] at heq
          exact hkeq (congrArg Prod.fst heq)
      exact hconn.subset_left_of_subset_union hWo hWcompl hdisj hsub_union
        ⟨h (copy m mid), ⟨copy m mid, ⟨mid, by simp [hmidA, hmidB], rfl⟩, rfl⟩,
          by rw [hval]; exact ⟨y0, by simp [hy0A, hy0B], by simp [copy, hy0B]⟩⟩
    have himg_cl : h '' (copy m '' univ) ⊆ copy σm '' univ := by
      have := (h.image_closure (copy m '' ({ptA, ptB}ᶜ : Set RigidSquare))).symm
      rw [closure_copy_interior m] at this
      rw [← this]
      have hsub := closure_mono himg_sub
      rwa [closure_copy_interior σm] at hsub
    -- Same for `h.symm` on `σm` gives equality `h '' (copy m '' univ) = copy σm '' univ`!
    have himg_eq : h '' (copy m '' univ) = copy σm '' univ := by
      apply Subset.antisymm himg_cl
      have hconn_inv : IsPreconnected (h.symm '' (copy σm '' ({ptA, ptB}ᶜ : Set RigidSquare))) :=
        (isPreconnected_rigidSquare_diff_AB.image _ (continuous_copy σm).continuousOn).image _
          h.symm.continuous.continuousOn
      let W : Set Point := copy m '' ({ptA, ptB}ᶜ : Set RigidSquare)
      have hWo : IsOpen W := isOpen_interior_image m hclAB.isOpen_compl
        (fun h ↦ h (Or.inl rfl)) (fun h ↦ h (Or.inr rfl))
      have hWcompl : IsOpen
          (⋃ k : ℤ, if k = m then ∅ else copy k '' ({ptA, ptB}ᶜ : Set RigidSquare)) :=
        isOpen_iUnion fun k ↦ by
          split_ifs
          · exact isOpen_empty
          · exact isOpen_interior_image k hclAB.isOpen_compl
              (fun h ↦ h (Or.inl rfl)) (fun h ↦ h (Or.inr rfl))
      have hsub_u : h.symm '' (copy σm '' ({ptA, ptB}ᶜ : Set RigidSquare)) ⊆
          W ∪ ⋃ k : ℤ, if k = m then ∅ else copy k '' ({ptA, ptB}ᶜ : Set RigidSquare) := by
        rintro _ ⟨_, ⟨x, hxAB, rfl⟩, rfl⟩
        rcases hp : h.symm (copy σm x) with ⟨k, ⟨z, hzB⟩⟩
        have hzA : z ≠ ptA := by
          intro hA
          have hgl : h.symm (copy σm x) = glue k := hp.trans (Prod.ext rfl (Subtype.ext hA))
          obtain ⟨l, hl⟩ := homeomorph_glue h k
          have h1 : copy σm x = glue l := by
            have := congrArg h hgl; rwa [h.apply_symm_apply, hl] at this
          exact not_isCutIntoTwoNonCompact_of_ne_glue (fun h ↦ hxAB (Or.inl h))
            (fun h ↦ hxAB (Or.inr h)) (h1 ▸ isCutIntoTwoNonCompact_glue l)
        have hzmem : (k, ⟨z, hzB⟩) ∈ copy k '' ({ptA, ptB}ᶜ : Set RigidSquare) :=
          ⟨z, by simp [hzA, hzB], by simp [copy, hzB]⟩
        by_cases hk : k = m
        · subst hk; exact Or.inl hzmem
        · exact Or.inr (mem_iUnion.2 ⟨k, by simp [hk, hzmem]⟩)
      have hdisj : Disjoint W
          (⋃ k : ℤ, if k = m then ∅ else copy k '' ({ptA, ptB}ᶜ : Set RigidSquare)) := by
        refine Set.disjoint_left.2 fun p hpW hpO ↦ ?_
        obtain ⟨u, huAB, rfl⟩ := hpW
        obtain ⟨k, hk⟩ := mem_iUnion.1 hpO
        by_cases hkeq : k = m
        · simp [hkeq] at hk
        · simp only [hkeq, ↓reduceIte] at hk
          obtain ⟨v, hvAB, heq⟩ := hk
          have huB : u ≠ ptB := fun h ↦ huAB (Or.inr h)
          have hvB : v ≠ ptB := fun h ↦ hvAB (Or.inr h)
          simp only [copy, huB, hvB, ↓reduceDIte] at heq
          exact hkeq (congrArg Prod.fst heq)
      have hinv_sub : h.symm '' (copy σm '' ({ptA, ptB}ᶜ : Set RigidSquare)) ⊆ W :=
        hconn_inv.subset_left_of_subset_union hWo hWcompl hdisj hsub_u
          ⟨copy m mid, ⟨h (copy m mid),
            by rw [hval]; exact ⟨y0, by simp [hy0A, hy0B], by simp [copy, hy0B]⟩,
            h.symm_apply_apply _⟩, ⟨mid, by simp [hmidA, hmidB], rfl⟩⟩
      have hinv_cl : h.symm '' (copy σm '' univ) ⊆ copy m '' univ := by
        have := (h.symm.image_closure (copy σm '' ({ptA, ptB}ᶜ : Set RigidSquare))).symm
        rw [closure_copy_interior σm] at this
        rw [← this]
        have hsub := closure_mono hinv_sub
        rwa [closure_copy_interior m] at hsub
      intro p hp
      have hq : h.symm p ∈ copy m '' univ := hinv_cl ⟨p, hp, rfl⟩
      exact ⟨h.symm p, hq, h.apply_symm_apply p⟩
    -- Induce a self-homeomorphism of `RigidSquare`; rigidity forces it to be `id`!
    have hmem : ∀ x : RigidSquare, ∃ z : RigidSquare, h (copy m x) = copy σm z := by
      intro x
      have hx : h (copy m x) ∈ copy σm '' univ :=
        himg_eq ▸ ⟨copy m x, ⟨x, mem_univ _, rfl⟩, rfl⟩
      obtain ⟨z, -, hz⟩ := hx
      exact ⟨z, hz.symm⟩
    have hmem_inv : ∀ z : RigidSquare, ∃ x : RigidSquare, h.symm (copy σm z) = copy m x := by
      intro z
      have hz : copy σm z ∈ h '' (copy m '' univ) := himg_eq.symm ▸ ⟨z, mem_univ _, rfl⟩
      obtain ⟨p, ⟨x, -, rfl⟩, hp⟩ := hz
      exact ⟨x, by simpa [hp] using h.symm_apply_apply (copy m x)⟩
    choose f hf using hmem
    choose g hg using hmem_inv
    let e : RigidSquare ≃ₜ RigidSquare :=
      { toFun := f
        invFun := g
        left_inv := fun x ↦ copy_injective m (by rw [← hg (f x), ← hf x, h.symm_apply_apply])
        right_inv := fun z ↦ copy_injective σm (by rw [← hf (g z), ← hg z, h.apply_symm_apply])
        continuous_toFun := (isClosedEmbedding_copy σm).isInducing.continuous_iff.2
          (by simpa [Function.comp_def, hf] using h.continuous.comp (continuous_copy m))
        continuous_invFun := (isClosedEmbedding_copy m).isInducing.continuous_iff.2
          (by simpa [Function.comp_def, hg] using h.symm.continuous.comp (continuous_copy σm)) }
    have hid : e = Homeomorph.refl RigidSquare := RigidSquare.rigidSpace.out e
    refine ⟨σm, fun x ↦ ?_⟩
    have hfx : f x = x := congrArg (fun k : RigidSquare ≃ₜ RigidSquare ↦ k x) hid
    simpa [hfx] using hf x
  let shiftIdx : ℤ → ℤ := fun m ↦ (hcopy_action m).choose
  have hshiftIdx : ∀ m x, h (copy m x) = copy (shiftIdx m) x :=
    fun m ↦ (hcopy_action m).choose_spec
  have hstep : ∀ m : ℤ, shiftIdx (m + 1) = shiftIdx m + 1 := by
    intro m
    have h1 : h (copy m ptB) = copy (shiftIdx m) ptB := hshiftIdx m ptB
    have h2 : h (copy (m + 1) ptA) = copy (shiftIdx (m + 1)) ptA := hshiftIdx (m + 1) ptA
    rw [copy_ptB, copy_ptB] at h1
    rw [copy_ptA, copy_ptA] at h2
    have h3 : glue (shiftIdx m + 1) = glue (shiftIdx (m + 1)) := h1.symm.trans h2
    exact (congrArg Prod.fst h3).symm
  have hshiftIdx_eq : ∀ m : ℤ, shiftIdx m = m + shiftIdx 0 := by
    intro m
    induction m using Int.induction_on with
    | zero => simp
    | succ n ih => rw [hstep n, ih]; omega
    | pred n ih =>
      have := hstep (-(n : ℤ) - 1)
      have h1 : -(n : ℤ) - 1 + 1 = -(n : ℤ) := by omega
      rw [h1] at this
      omega
  refine ⟨shiftIdx 0, fun ⟨m, ⟨x, hxB⟩⟩ ↦ ?_⟩
  have h1 := hshiftIdx m x
  rw [hshiftIdx_eq m] at h1
  simp only [copy, hxB, ↓reduceDIte] at h1
  exact h1

/-- The homeomorphism group of `Point` is countable (isomorphic to `ℤ`). -/
theorem countableHomeomorphismGroup : CountableHomeomorphismGroup Point := by
  refine ⟨?_⟩
  have hinj : Injective (fun h : Point ≃ₜ Point ↦ (homeomorph_is_shift h).choose) := by
    intro h₁ h₂ heq
    apply Homeomorph.ext
    intro p
    have h1 := (homeomorph_is_shift h₁).choose_spec p
    have h2 := (homeomorph_is_shift h₂).choose_spec p
    dsimp only at heq
    rw [h1, h2, heq]
  exact hinj.countable

end TopologyByExample.Spaces.IntegerShiftRigidSpace

