/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.Spaces.BennettLutzerMooreSpace

/-!
# Refutation of Martin's conjecture (`TBE-OP-2258`)

We refute `TBE-OP-2258` (`MartinDevelopableScottDomainIffCechComplete`): there exists a
Čech-complete Moore space (`BennettLutzerMooreSpace.Space`) that is not Scott-domain
representable.

Every bounded-complete continuous dcpo `(D, ≤)` satisfies a finite-intersection-property
compactness principle on the upper closures `{x ∈ max(D) | k ≤ x}` of way-below elements:
finite intersections yield finite upper-bounded sets, whose suprema form a directed set in `D`,
and Zorn's lemma lifts the directed supremum to a maximal element. Applying this to
`BennettLutzerMooreSpace.not_fip_intersection_basicNbhd` yields a direct contradiction.

## References

* H. Bennett, D. Lutzer, *Scott-representability of some spaces of Tall and Miškin*,
  Applied General Topology 9(2) (2008), 281–292, Lemma 2.3, Corollary 2.4, §3(d).
* H. Bennett, D. Lutzer, G. M. Reed, *Domain representability and the Choquet game in Moore
  and BCO-spaces*, Topology Appl. 155 (2008), 445–458.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.RecentProgress2
open TopologyByExample.BennettLutzerMooreSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2258

theorem isMooreSpace_bennettLutzer : IsMooreSpace BennettLutzerMooreSpace.Space :=
  ⟨inferInstance, inferInstance, devCover,
    fun m => ⟨devCover_isOpen m, devCover_sUnion m⟩,
    fun z U hU hzU => by
      obtain ⟨m, hm⟩ := devCover_star_subset z U hU hzU
      refine ⟨m, fun w hw => hm ?_⟩
      obtain ⟨V, ⟨hVm, hzV⟩, hwV⟩ := hw
      exact mem_iUnion₂.2 ⟨V, ⟨hVm, hzV⟩, hwV⟩⟩

theorem isCechComplete_bennettLutzer : IsCechComplete BennettLutzerMooreSpace.Space :=
  ⟨inferInstance, isGDelta_range_stoneCechUnit⟩

theorem not_isScottDomainRepresentable_bennettLutzer :
    ¬ IsScottDomainRepresentable BennettLutzerMooreSpace.Space := by
  rintro ⟨D, po, hdir, hbc, hcont, ⟨e⟩⟩
  let : PartialOrder D := po
  let isDir (S : Set D) : Prop :=
    S.Nonempty ∧ ∀ a ∈ S, ∀ b ∈ S, ∃ c ∈ S, a ≤ c ∧ b ≤ c
  let hasSup (S : Set D) (s : D) : Prop :=
    (∀ a ∈ S, a ≤ s) ∧ ∀ u : D, (∀ a ∈ S, a ≤ u) → s ≤ u
  let wayBelow (k d : D) : Prop :=
    ∀ S : Set D, ∀ s : D, isDir S → hasSup S s → d ≤ s → ∃ a ∈ S, k ≤ a
  let tScott : TopologicalSpace D :=
    { IsOpen := fun U =>
        (∀ a ∈ U, ∀ b : D, a ≤ b → b ∈ U) ∧
        ∀ S : Set D, ∀ s : D, isDir S → hasSup S s → s ∈ U → (S ∩ U).Nonempty
      isOpen_univ := ⟨fun _ _ _ _ => trivial, fun _ _ hS _ _ =>
        let ⟨a, ha⟩ := hS.1; ⟨a, ha, trivial⟩⟩
      isOpen_inter := fun _ _ hU hV =>
        ⟨fun a ha b hab => ⟨hU.1 a ha.1 b hab, hV.1 a ha.2 b hab⟩,
         fun S s hS hs hUV =>
          let ⟨a, haS, haU⟩ := hU.2 S s hS hs hUV.1
          let ⟨b, hbS, hbV⟩ := hV.2 S s hS hs hUV.2
          let ⟨c, hcS, hac, hbc⟩ := hS.2 a haS b hbS
          ⟨c, hcS, hU.1 a haU c hac, hV.1 b hbV c hbc⟩⟩
      isOpen_sUnion := fun _ h𝒮 =>
        ⟨fun a ⟨U, hU, haU⟩ b hab => ⟨U, hU, (h𝒮 U hU).1 a haU b hab⟩,
         fun S s hS hs ⟨U, hU, hsU⟩ =>
          let ⟨a, haS, haU⟩ := (h𝒮 U hU).2 S s hS hs hsU
          ⟨a, haS, U, hU, haU⟩⟩ }
  let MaxD := {d : D // ∀ x : D, d ≤ x → x = d}
  -- Every element of a dcpo lies below some maximal element (by Zorn's lemma).
  have hmax : ∀ d : D, ∃ m : MaxD, d ≤ m.val := by
    intro d
    obtain ⟨m, hdm, hm⟩ := zorn_le_nonempty₀ (Ici d) (fun c hc hchain a ha => by
      have hcdir : isDir c := ⟨⟨a, ha⟩, fun x hx y hy => by
        rcases hchain.total hx hy with hxy | hyx
        · exact ⟨y, hy, hxy, le_rfl⟩
        · exact ⟨x, hx, le_rfl, hyx⟩⟩
      obtain ⟨s, hs⟩ := hdir c hcdir
      exact ⟨s, le_trans (hc ha) (hs.1 a ha), fun b hb => hs.1 b hb⟩) d le_rfl
    exact ⟨⟨m, fun x hmx => le_antisymm (hm.le_of_ge (le_trans hdm hmx) hmx) hmx⟩, hdm⟩
  -- For each `y : Cantor`, choose `k y ∈ D` with
  -- `e (limit y) ∈ B(k y) ⊆ C(k y) ⊆ e '' basicNbhd y 0`.
  have hopen_way : ∀ k : D, @IsOpen D tScott {d : D | wayBelow k d} := by
    intro k
    refine ⟨fun a ha b hab S s hS hs hbs => ha S s hS hs (le_trans hab hbs), ?_⟩
    intro S s hS hs hks
    -- Interpolation in a continuous dcpo: if `k ≪ s` and `s = ⋁ S` directed, `∃ a ∈ S, k ≪ a`.
    let T : Set D := ⋃ a ∈ S, {x : D | wayBelow x a}
    have hTdir : isDir T := by
      obtain ⟨a₀, ha₀⟩ := hS.1
      obtain ⟨x₀, hx₀⟩ := (hcont a₀).1.1
      refine ⟨⟨x₀, mem_iUnion₂.2 ⟨a₀, ha₀, hx₀⟩⟩, ?_⟩
      intro x hx y hy
      obtain ⟨a, haS, hxa⟩ := mem_iUnion₂.1 hx
      obtain ⟨b, hbS, hyb⟩ := mem_iUnion₂.1 hy
      obtain ⟨c, hcS, hac, hbc⟩ := hS.2 a haS b hbS
      have hxc : wayBelow x c := fun S' s' hS' hs' hcs' => hxa S' s' hS' hs' (le_trans hac hcs')
      have hyc : wayBelow y c := fun S' s' hS' hs' hcs' => hyb S' s' hS' hs' (le_trans hbc hcs')
      obtain ⟨z, hzc, hxz, hyz⟩ := (hcont c).1.2 x hxc y hyc
      exact ⟨z, mem_iUnion₂.2 ⟨c, hcS, hzc⟩, hxz, hyz⟩
    have hTsup : hasSup T s := by
      refine ⟨fun x hx => ?_, fun u hu => ?_⟩
      · obtain ⟨a, haS, hxa⟩ := mem_iUnion₂.1 hx
        exact le_trans ((hcont a).2.1 x hxa) (hs.1 a haS)
      · exact hs.2 u fun a haS => (hcont a).2.2 u fun x hxa => hu x (mem_iUnion₂.2 ⟨a, haS, hxa⟩)
    obtain ⟨x, hxT, hkx⟩ := hks T s hTdir hTsup le_rfl
    obtain ⟨a, haS, hxa⟩ := mem_iUnion₂.1 hxT
    exact ⟨a, haS, fun S' s' hS' hs' has' => by
      obtain ⟨b, hbS', hxb⟩ := hxa S' s' hS' hs' has'
      exact ⟨b, hbS', le_trans hkx hxb⟩⟩
  have hchoose : ∀ y : Cantor, ∃ k : D,
      wayBelow k (e (Space.limit y)).val ∧
      ∀ z : Space, k ≤ (e z).val → z ∈ basicNbhd y 0 := by
    intro y
    have hUopen : @IsOpen MaxD (@instTopologicalSpaceSubtype D _ tScott)
        (e '' basicNbhd y 0) :=
      e.isOpenMap _ (isOpen_basicNbhd y 0)
    rw [isOpen_induced_iff] at hUopen
    obtain ⟨U, hUo, hUeq⟩ := hUopen
    have hyU : (e (Space.limit y)).val ∈ U := by
      have : e (Space.limit y) ∈ Subtype.val ⁻¹' U := by
        rw [hUeq]
        exact ⟨Space.limit y, limit_mem_basicNbhd y 0, rfl⟩
      exact this
    obtain ⟨k, hky, hkU⟩ := hUo.2 _ _ (hcont (e (Space.limit y)).val).1
      (hcont (e (Space.limit y)).val).2 hyU
    refine ⟨k, hky, fun z hkz => ?_⟩
    have hzU : e z ∈ Subtype.val ⁻¹' U := hUo.1 k hkU (e z).val hkz
    rw [hUeq] at hzU
    obtain ⟨w, hw, hwz⟩ := hzU
    exact (e.injective hwz) ▸ hw
  choose k hky hkN using hchoose
  let B : Cantor → Set Space := fun y => {z | wayBelow (k y) (e z).val}
  let C : Cantor → Set Space := fun y => {z | k y ≤ (e z).val}
  have hBo : ∀ y, IsOpen (B y) := fun y => by
    have h1 : @IsOpen MaxD (@instTopologicalSpaceSubtype D _ tScott)
        (Subtype.val ⁻¹' {d : D | wayBelow (k y) d}) :=
      (hopen_way (k y)).preimage (@continuous_subtypeVal D tScott _)
    exact h1.preimage e.continuous
  have hBC : ∀ y, B y ⊆ C y := fun y z hz => (hcont (e z).val).2.1 (k y) hz
  obtain ⟨I, hFIP, hEmpty⟩ := not_fip_intersection_basicNbhd B C hBo hky hBC hkN
  -- Since `D` is bounded-complete, the finite suprema of `{k y | y ∈ F}` form a directed set.
  let supF : ∀ F : Finset Cantor, F.Nonempty → (↑F : Set Cantor) ⊆ I →
      ∃ s : D, hasSup (k '' (↑F : Set Cantor)) s := by
    intro F hFne hFI
    obtain ⟨z, hz⟩ := hFIP F hFne hFI
    rw [mem_iInter₂] at hz
    refine hbc (k '' (↑F : Set Cantor)) ⟨(e z).val, ?_⟩
    rintro _ ⟨y, hyF, rfl⟩
    exact hz y hyF
  let S : Set D := {s : D | ∃ F : Finset Cantor, F.Nonempty ∧ (↑F : Set Cantor) ⊆ I ∧
    hasSup (k '' (↑F : Set Cantor)) s}
  have hIne : I.Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty] at h
    rw [h] at hEmpty
    have : Space.limit (fun _ => false) ∈ (⋂ y ∈ (∅ : Set Cantor), C y) := by simp
    rw [hEmpty] at this
    exact this
  have hSdir : isDir S := by
    obtain ⟨y₀, hy₀⟩ := hIne
    obtain ⟨s₀, hs₀⟩ := supF {y₀} (Finset.singleton_nonempty y₀)
      (by simpa using hy₀)
    refine ⟨⟨s₀, {y₀}, Finset.singleton_nonempty y₀, by simpa using hy₀, hs₀⟩, ?_⟩
    rintro a ⟨F₁, hF₁ne, hF₁I, ha⟩ b ⟨F₂, hF₂ne, hF₂I, hb⟩
    classical
    have hF12ne : (F₁ ∪ F₂).Nonempty := hF₁ne.mono Finset.subset_union_left
    have hF12I : (↑(F₁ ∪ F₂) : Set Cantor) ⊆ I := by
      rw [Finset.coe_union]
      exact union_subset hF₁I hF₂I
    obtain ⟨c, hc⟩ := supF (F₁ ∪ F₂) hF12ne hF12I
    refine ⟨c, ⟨F₁ ∪ F₂, hF12ne, hF12I, hc⟩, ?_, ?_⟩
    · exact ha.2 c fun _ ⟨y, hy, hyEq⟩ => hyEq ▸ hc.1 _ ⟨y, Finset.mem_union_left F₂ hy, rfl⟩
    · exact hb.2 c fun _ ⟨y, hy, hyEq⟩ => hyEq ▸ hc.1 _ ⟨y, Finset.mem_union_right F₁ hy, rfl⟩
  obtain ⟨s, hs⟩ := hdir S hSdir
  obtain ⟨m, hsm⟩ := hmax s
  have hm_inter : e.symm m ∈ ⋂ y ∈ I, C y := by
    rw [mem_iInter₂]
    intro y hyI
    change k y ≤ (e (e.symm m)).val
    rw [e.apply_symm_apply]
    obtain ⟨sy, hsy⟩ := supF {y} (Finset.singleton_nonempty y) (by simpa using hyI)
    have hky_le : k y ≤ sy := hsy.1 (k y) ⟨y, Finset.mem_singleton_self y, rfl⟩
    have hsy_le : sy ≤ s := hs.1 sy ⟨{y}, Finset.singleton_nonempty y, by simpa using hyI, hsy⟩
    exact le_trans (le_trans hky_le hsy_le) hsm
  rw [hEmpty] at hm_inter
  exact hm_inter

/-- **Refutation of `TBE-OP-2258` (`MartinDevelopableScottDomainIffCechComplete`).**
Bennett and Lutzer's Moore space is Čech-complete but not Scott-domain representable. -/
theorem not_martinDevelopableScottDomainIffCechComplete :
    ¬ MartinDevelopableScottDomainIffCechComplete := by
  intro h
  exact not_isScottDomainRepresentable_bennettLutzer
    ((h BennettLutzerMooreSpace.Space isMooreSpace_bennettLutzer).2 isCechComplete_bennettLutzer)

end TopologyByExample.OpenProblems.Solutions.TbeOp2258
