/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CrossFan
public import TopologyByExample.Spaces.MillerCorkscrewAttachments
public import TopologyByExample.Spaces.MillerPowerBlowUps
public import TopologyByExample.Spaces.CHScatteredQuotients
public import TopologyByExample.Spaces.DiamondScatteredInterval
public import TopologyByExample.Spaces.StationaryGraphQuotients
public import TopologyByExample.Theorems.CorkscrewMillerMainClosures
import Mathlib.Tactic.TypeStar

/-!
# Main-property closures for medium cluster 1 base spaces

This file closes unknown main-property cells for base spaces in
`HomeomorphismGroupSpaces`, `CrossFan`, `BernsteinNiemytzkiCorkscrew`,
`MillerCorkscrewAttachments`, `MillerPowerBlowUps`, `CHScatteredQuotients`,
`DiamondScatteredInterval`, and `StationaryGraphQuotients`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MediumCluster1MainClosures

/-! ### 1. `FourPointCrown` -/

namespace FourPointCrown

theorem not_semiregularSpace : ¬ SemiregularSpace TopologyByExample.FourPointCrown := by
  intro hsr
  let p0 : TopologyByExample.FourPointCrown := ⟨false, false⟩
  let U : Set TopologyByExample.FourPointCrown := {x | x = p0 ∨ x.top = true}
  have hUo : IsOpen U := fun _ _ _ _ hw ↦ Or.inr hw
  obtain ⟨V, hVreg, hmemV, hVU⟩ :=
    hsr.isTopologicalBasis.exists_subset_of_mem_open (Or.inl rfl) hUo
  have hVo : IsOpen V := hsr.isTopologicalBasis.isOpen hVreg
  have hclV : closure V = univ := by
    apply eq_univ_of_forall
    intro z
    rw [mem_closure_iff]
    intro W hWo hzW
    cases hz : z.top with
    | true =>
      exact ⟨z, hzW, hVo p0 hmemV rfl z hz⟩
    | false =>
      exact ⟨⟨true, false⟩, hWo z hzW hz ⟨true, false⟩ rfl,
        hVo p0 hmemV rfl ⟨true, false⟩ rfl⟩
  have hVuniv : V = univ := by
    have hreg : interior (closure V) = V := hVreg
    rw [hclV, interior_univ] at hreg
    exact hreg.symm
  have hmemU : (⟨false, true⟩ : TopologyByExample.FourPointCrown) ∈ U :=
    hVU (hVuniv ▸ mem_univ _)
  rcases hmemU with h | h
  · exact absurd (congrArg TopologyByExample.FourPointCrown.side h) (by decide)
  · exact absurd h (by decide)

end FourPointCrown

/-! ### 2. `SierpinskiCube` -/

namespace SierpinskiCube

private theorem top_mem_of_isOpen {U : Set TopologyByExample.SierpinskiCube}
    (hUo : IsOpen U) (hUne : U.Nonempty) : (fun _ : Fin 3 ↦ True) ∈ U := by
  obtain ⟨f, hfU⟩ := hUne
  rw [isOpen_pi_iff] at hUo
  obtain ⟨I, u, hu, hIU⟩ := hUo f hfU
  refine hIU fun i hi ↦ ?_
  exact Topology.IsUpper.isUpperSet_of_isOpen (hu i hi).1 (fun _ ↦ trivial) (hu i hi).2

private theorem bot_mem_of_isClosed {F : Set TopologyByExample.SierpinskiCube}
    (hFc : IsClosed F) (hFne : F.Nonempty) : (fun _ : Fin 3 ↦ False) ∈ F := by
  by_contra hnot
  have hmem : (fun _ : Fin 3 ↦ False) ∈ Fᶜ := hnot
  have hUo : IsOpen Fᶜ := hFc.isOpen_compl
  obtain ⟨f, hfF⟩ := hFne
  rw [isOpen_pi_iff] at hUo
  obtain ⟨I, u, hu, hIU⟩ := hUo _ hmem
  have hfFc : f ∈ Fᶜ := hIU fun i hi ↦
    Topology.IsUpper.isUpperSet_of_isOpen (hu i hi).1 False.elim (hu i hi).2
  exact hfFc hfF

theorem preirreducibleSpace : PreirreducibleSpace TopologyByExample.SierpinskiCube :=
  ⟨fun _ _ hu hv ⟨x, _, hxu⟩ ⟨y, _, hyv⟩ ↦
    ⟨fun _ ↦ True, mem_univ _, top_mem_of_isOpen hu ⟨x, hxu⟩, top_mem_of_isOpen hv ⟨y, hyv⟩⟩⟩

theorem ultraconnectedSpace : UltraconnectedSpace TopologyByExample.SierpinskiCube :=
  ⟨fun x y ↦ ⟨fun _ ↦ False,
    bot_mem_of_isClosed isClosed_closure ⟨x, subset_closure (mem_singleton x)⟩,
    bot_mem_of_isClosed isClosed_closure ⟨y, subset_closure (mem_singleton y)⟩⟩⟩

theorem not_completelyNormalSpace :
    ¬ CompletelyNormalSpace TopologyByExample.SierpinskiCube := by
  intro hcn
  let a : TopologyByExample.SierpinskiCube := fun i ↦ i = 0
  let b : TopologyByExample.SierpinskiCube := fun i ↦ i = 1
  have h1 : Disjoint (closure ({a} : Set TopologyByExample.SierpinskiCube)) {b} := by
    refine disjoint_left.mpr fun x hxa hxb ↦ ?_
    rw [mem_singleton_iff] at hxb
    subst hxb
    have ho : IsOpen ((fun p : TopologyByExample.SierpinskiCube ↦ p 1) ⁻¹' {True}) :=
      isOpen_singleton_true.preimage (continuous_apply 1)
    have hb_mem : b ∈ (fun p : TopologyByExample.SierpinskiCube ↦ p 1) ⁻¹' {True} := by
      simp only [Fin.isValue, preimage_singleton_true, mem_ofPred_eq, b]
    obtain ⟨y, hy, hya⟩ := mem_closure_iff.mp hxa _ ho hb_mem
    rw [mem_singleton_iff] at hya
    subst hya
    simp only [Fin.isValue, preimage_singleton_true, mem_ofPred_eq, one_ne_zero, a] at hy
  have h2 : Disjoint ({a} : Set TopologyByExample.SierpinskiCube) (closure {b}) := by
    refine disjoint_right.mpr fun x hxb hxa ↦ ?_
    rw [mem_singleton_iff] at hxa
    subst hxa
    have ho : IsOpen ((fun p : TopologyByExample.SierpinskiCube ↦ p 0) ⁻¹' {True}) :=
      isOpen_singleton_true.preimage (continuous_apply 0)
    have ha_mem : a ∈ (fun p : TopologyByExample.SierpinskiCube ↦ p 0) ⁻¹' {True} := by
      simp only [Fin.isValue, preimage_singleton_true, mem_ofPred_eq, a]
    obtain ⟨y, hy, hyb⟩ := mem_closure_iff.mp hxb _ ho ha_mem
    rw [mem_singleton_iff] at hyb
    subst hyb
    simp only [Fin.isValue, preimage_singleton_true, mem_ofPred_eq, zero_ne_one, b] at hy
  have hdisj := hcn.completely_normal h1 h2
  obtain ⟨U, hU, V, hV, hUV⟩ := Filter.disjoint_iff.mp hdisj
  obtain ⟨U', hU'o, haU', hU'sub⟩ := mem_nhdsSet_iff_exists.mp hU
  obtain ⟨V', hV'o, hbV', hV'sub⟩ := mem_nhdsSet_iff_exists.mp hV
  exact Set.disjoint_left.mp hUV
    (hU'sub (top_mem_of_isOpen hU'o ⟨a, haU' rfl⟩))
    (hV'sub (top_mem_of_isOpen hV'o ⟨b, hbV' rfl⟩))

theorem fullyT4Space : FullyT4Space TopologyByExample.SierpinskiCube := by
  refine ⟨fun U hUo hUcov ↦ ?_⟩
  obtain ⟨u₀, hu₀U, hbot⟩ := mem_sUnion.mp (hUcov ▸ mem_univ (fun _ : Fin 3 ↦ False))
  have hu₀_univ : u₀ = univ := by
    apply eq_univ_of_forall
    intro f
    have hUo' := hUo u₀ hu₀U
    rw [isOpen_pi_iff] at hUo'
    obtain ⟨I, u, hu, hIU⟩ := hUo' _ hbot
    exact hIU fun i hi ↦
      Topology.IsUpper.isUpperSet_of_isOpen (hu i hi).1 False.elim (hu i hi).2
  refine ⟨{univ}, ?_, by simp only [sUnion_singleton], fun _ ↦ ⟨u₀, hu₀U, fun v hv _ ↦ ?_⟩⟩
  · rintro _ rfl; exact isOpen_univ
  · rw [mem_singleton_iff.mp hv, hu₀_univ]

theorem not_biconnectedSpace : ¬ BiconnectedSpace TopologyByExample.SierpinskiCube := by
  intro hbi
  let A : Set TopologyByExample.SierpinskiCube :=
    (fun p : TopologyByExample.SierpinskiCube ↦ p 0) ⁻¹' {True}
  let B : Set TopologyByExample.SierpinskiCube := Aᶜ
  have hAo : IsOpen A := isOpen_singleton_true.preimage (continuous_apply 0)
  have hBc : IsClosed B := hAo.isClosed_compl
  have hApre : IsPreconnected A := by
    intro U V hUo hVo _ hAU hAV
    have htU := top_mem_of_isOpen (hAo.inter hUo) hAU
    have htV := top_mem_of_isOpen (hAo.inter hVo) hAV
    exact ⟨fun _ ↦ True, rfl, htU.2, htV.2⟩
  have hBpre : IsPreconnected B := by
    rw [isPreconnected_iff_subset_of_disjoint_closed]
    intro S T hSc hTc hST hdisj
    by_cases h1 : (B ∩ S).Nonempty
    · by_cases h2 : (B ∩ T).Nonempty
      · have hb1 := bot_mem_of_isClosed (hBc.inter hSc) h1
        have hb2 := bot_mem_of_isClosed (hBc.inter hTc) h2
        exact (eq_empty_iff_forall_notMem.mp hdisj _ ⟨hb1.1, hb1.2, hb2.2⟩).elim
      · left
        intro x hxB
        rcases hST hxB with hxS | hxT
        · exact hxS
        · exact (h2 ⟨x, hxB, hxT⟩).elim
    · right
      intro x hxB
      rcases hST hxB with hxS | hxT
      · exact (h1 ⟨x, hxB, hxS⟩).elim
      · exact hxT
  rcases hbi.partition_subsingleton A B hApre hBpre
      (disjoint_left.mpr fun _ h1 h2 ↦ h2 h1)
      (by ext f; simp [A, B]) with hAs | hBs
  · have heq := hAs (show (fun _ : Fin 3 ↦ True) ∈ A from rfl)
      (show (fun i : Fin 3 ↦ i = 0) ∈ A by simp [A])
    have := congrFun heq 1
    exact absurd (Eq.mp this trivial) (by decide)
  · have heq := hBs (show (fun _ : Fin 3 ↦ False) ∈ B from fun h ↦ by simp [A] at h)
      (show (fun i : Fin 3 ↦ i = 1) ∈ B from fun h ↦ by simp [A] at h)
    have := congrFun heq 1
    exact Eq.mp this.symm rfl

end SierpinskiCube

/-! ### 3. `RightOrderIntegers` -/

namespace RightOrderIntegers

theorem preirreducibleSpace : PreirreducibleSpace TopologyByExample.RightOrderIntegers :=
  ⟨fun u v hu hv ⟨x, _, hxu⟩ ⟨y, _, hyv⟩ ↦ by
    obtain ⟨z, hzu, hzv⟩ := Topology.IsUpper.inter_nonempty_of_isOpen hu hv ⟨x, hxu⟩ ⟨y, hyv⟩
    exact ⟨z, mem_univ _, hzu, hzv⟩⟩

theorem ultraconnectedSpace : UltraconnectedSpace TopologyByExample.RightOrderIntegers := by
  refine ⟨fun x y ↦ ?_⟩
  let m : TopologyByExample.RightOrderIntegers :=
    Topology.WithUpper.toUpper (min (Topology.WithUpper.ofUpper x) (Topology.WithUpper.ofUpper y))
  refine ⟨m, ?_, ?_⟩
  · rw [← specializes_iff_mem_closure, Topology.IsUpper.specializes_iff]
    exact min_le_left _ _
  · rw [← specializes_iff_mem_closure, Topology.IsUpper.specializes_iff]
    exact min_le_right _ _

theorem completelyNormalSpace : CompletelyNormalSpace TopologyByExample.RightOrderIntegers := by
  refine ⟨fun A B hAB hBA ↦ ?_⟩
  rcases A.eq_empty_or_nonempty with rfl | ⟨a, haA⟩
  · simp only [nhdsSet_empty, disjoint_bot_left]
  rcases B.eq_empty_or_nonempty with rfl | ⟨b, hbB⟩
  · simp only [nhdsSet_empty, disjoint_bot_right]
  exfalso
  rcases le_total (Topology.WithUpper.ofUpper a) (Topology.WithUpper.ofUpper b) with hab | hba
  · have ha_clB : a ∈ closure B := by
      have : b ⤳ a := Topology.IsUpper.specializes_iff.mpr hab
      exact closure_mono (singleton_subset_iff.mpr hbB) (specializes_iff_mem_closure.mp this)
    exact Set.disjoint_left.mp hBA haA ha_clB
  · have hb_clA : b ∈ closure A := by
      have : a ⤳ b := Topology.IsUpper.specializes_iff.mpr hba
      exact closure_mono (singleton_subset_iff.mpr haA) (specializes_iff_mem_closure.mp this)
    exact Set.disjoint_left.mp hAB hb_clA hbB

theorem secondCountableTopology : SecondCountableTopology TopologyByExample.RightOrderIntegers := by
  have hbasis := Topology.IsUpper.isTopologicalBasis_insert_univ_subbasis
    (α := TopologyByExample.RightOrderIntegers)
  have hcount : (insert (univ : Set TopologyByExample.RightOrderIntegers)
      (Set.range fun a : TopologyByExample.RightOrderIntegers ↦ (Iic a)ᶜ)).Countable := by
    have : Countable TopologyByExample.RightOrderIntegers :=
      Countable.of_equiv ℤ Topology.WithUpper.toUpper
    exact (countable_range _).insert _
  exact ⟨⟨_, hcount, hbasis.eq_generateFrom⟩⟩

private theorem isOpen_Ici_rightOrder (x : TopologyByExample.RightOrderIntegers) :
    IsOpen (Ici x) := by
  have heq : (Ici x : Set TopologyByExample.RightOrderIntegers) =
      (Iic (Topology.WithUpper.toUpper (Topology.WithUpper.ofUpper x - 1)))ᶜ := by
    ext y
    simp only [mem_Ici, mem_compl_iff, mem_Iic]
    change Topology.WithUpper.ofUpper x ≤ Topology.WithUpper.ofUpper y ↔
      ¬(Topology.WithUpper.ofUpper y ≤ Topology.WithUpper.ofUpper x - 1)
    omega
  rw [heq]
  exact isClosed_Iic.isOpen_compl

/-- The principal upper set at each integer is its least open neighbourhood. -/
theorem alexandrov : AlexandrovDiscrete TopologyByExample.RightOrderIntegers := by
  constructor
  intro S hs
  refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  apply mem_of_superset ((isOpen_Ici_rightOrder x).mem_nhds self_mem_Ici)
  exact fun _ hy U hu ↦ Topology.IsUpper.isUpperSet_of_isOpen (hs U hu) hy (hx U hu)

private theorem isCompact_Ici_rightOrder (x : TopologyByExample.RightOrderIntegers) :
    IsCompact (Ici x) := by
  rw [isCompact_iff_finite_subcover]
  intro ι U hUo hcov
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_Ici.mpr le_rfl))
  refine ⟨{i}, fun y hy ↦ ?_⟩
  exact mem_iUnion₂.mpr ⟨i, Finset.mem_singleton_self i,
    Topology.IsUpper.isUpperSet_of_isOpen (hUo i) hy hi⟩

theorem locallyCompactSpace : LocallyCompactSpace TopologyByExample.RightOrderIntegers := by
  refine ⟨fun x s hs ↦ ?_⟩
  have hIci_sub : Ici x ⊆ s := by
    obtain ⟨U, hUs, hUo, hxU⟩ := mem_nhds_iff.mp hs
    exact fun y hy ↦ hUs (Topology.IsUpper.isUpperSet_of_isOpen hUo hy hxU)
  exact ⟨Ici x, (isOpen_Ici_rightOrder x).mem_nhds (mem_Ici.mpr le_rfl), hIci_sub,
    isCompact_Ici_rightOrder x⟩

theorem coherentSpace : CoherentSpace TopologyByExample.RightOrderIntegers := by
  refine ⟨fun K₁ K₂ hK₁c hK₁s hK₂c hK₂s ↦ ?_⟩
  rcases (K₁ ∩ K₂).eq_empty_or_nonempty with hemp | hne
  · rw [hemp]; exact isCompact_empty
  · have hex_min : ∀ K : Set TopologyByExample.RightOrderIntegers,
        IsCompact K → K.Nonempty → ∃ m ∈ K, ∀ x ∈ K, m ≤ x := by
      intro K hKc hKne
      by_contra! hno
      have hcov : K ⊆ ⋃ n : ℤ, (Iic (Topology.WithUpper.toUpper n))ᶜ := fun x hxK ↦ by
        obtain ⟨y, hyK, hyx⟩ := hno x hxK
        refine mem_iUnion.mpr ⟨Topology.WithUpper.ofUpper y, ?_⟩
        simp only [mem_compl_iff, mem_Iic]
        exact fun hle ↦ hyx.not_ge hle
      obtain ⟨F, hF⟩ := hKc.elim_finite_subcover
        (fun n : ℤ ↦ (Iic (Topology.WithUpper.toUpper n))ᶜ)
        (fun _ ↦ isClosed_Iic.isOpen_compl) hcov
      rcases F.eq_empty_or_nonempty with rfl | hFne
      · obtain ⟨x, hxK⟩ := hKne
        simpa only [Finset.notMem_empty, compl_Iic, iUnion_of_empty, iUnion_empty,
            mem_empty_iff_false] using hF hxK
      · let m : ℤ := F.min' hFne
        have hmF : m ∈ F := Finset.min'_mem F hFne
        obtain ⟨x, hxK⟩ := hKne
        have hlt_all : ∀ y ∈ K, m < Topology.WithUpper.ofUpper y := fun y hyK ↦ by
          obtain ⟨n, hnF, hyn⟩ := mem_iUnion₂.mp (hF hyK)
          simp only [mem_compl_iff, mem_Iic] at hyn
          have hmn : m ≤ n := Finset.min'_le F n hnF
          change ¬(Topology.WithUpper.ofUpper y ≤ n) at hyn
          omega
        -- Wait: `K` is bounded below by `m`, so `K` has a least element in `ℤ`!
        let S : Set ℕ := {k : ℕ | Topology.WithUpper.toUpper (m + (k : ℤ)) ∈ K}
        have hSne : S.Nonempty := by
          have hxm := hlt_all x hxK
          refine ⟨(Topology.WithUpper.ofUpper x - m).toNat, ?_⟩
          change Topology.WithUpper.toUpper (m + ((Topology.WithUpper.ofUpper x - m).toNat : ℤ)) ∈ K
          have heq : m + ((Topology.WithUpper.ofUpper x - m).toNat : ℤ) =
              Topology.WithUpper.ofUpper x := by omega
          rw [heq]
          exact hxK
        classical
        let k₀ : ℕ := Nat.find hSne
        have hk₀ : Topology.WithUpper.toUpper (m + (k₀ : ℤ)) ∈ K := Nat.find_spec hSne
        obtain ⟨y, hyK, hy_lt⟩ := hno _ hk₀
        have hym := hlt_all y hyK
        have hlt_k₀ : (Topology.WithUpper.ofUpper y - m).toNat < k₀ := by
          change Topology.WithUpper.ofUpper y < m + (k₀ : ℤ) at hy_lt
          omega
        refine Nat.find_min hSne hlt_k₀ ?_
        change Topology.WithUpper.toUpper (m + ((Topology.WithUpper.ofUpper y - m).toNat : ℤ)) ∈ K
        have heq : m + ((Topology.WithUpper.ofUpper y - m).toNat : ℤ) =
            Topology.WithUpper.ofUpper y := by omega
        rw [heq]
        exact hyK
    obtain ⟨m₁, hm₁K, hm₁le⟩ := hex_min K₁ hK₁c (hne.mono inter_subset_left)
    obtain ⟨m₂, hm₂K, hm₂le⟩ := hex_min K₂ hK₂c (hne.mono inter_subset_right)
    have hsat_upper : ∀ {K : Set TopologyByExample.RightOrderIntegers},
        IsSaturated K → ∀ {x y}, x ∈ K → x ≤ y → y ∈ K := by
      intro K hKs x y hxK hxy
      rw [← hKs] at hxK ⊢
      intro U hU
      exact Topology.IsUpper.isUpperSet_of_isOpen hU.1 hxy (hxK U hU)
    let m : TopologyByExample.RightOrderIntegers :=
      Topology.WithUpper.toUpper
        (max (Topology.WithUpper.ofUpper m₁) (Topology.WithUpper.ofUpper m₂))
    have heq : K₁ ∩ K₂ = Ici m := by
      ext z
      simp only [mem_inter_iff, mem_Ici]
      constructor
      · rintro ⟨hz₁, hz₂⟩
        exact max_le (hm₁le z hz₁) (hm₂le z hz₂)
      · intro hmz
        exact ⟨hsat_upper hK₁s hm₁K (le_trans (le_max_left _ _) hmz),
          hsat_upper hK₂s hm₂K (le_trans (le_max_right _ _) hmz)⟩
    rw [heq]
    exact isCompact_Ici_rightOrder m

theorem locallyPathConnectedSpace :
    LocallyPathConnectedSpace TopologyByExample.RightOrderIntegers := by
  have hpath : ∀ a b : TopologyByExample.RightOrderIntegers, a ≤ b →
      ∃ γ : Path a b, range γ ⊆ Ici a := by
    intro a b hab
    let f : unitInterval → TopologyByExample.RightOrderIntegers := fun t ↦ if t = 0 then a else b
    have hf : Continuous f := by
      rw [Topology.IsUpper.isTopologicalBasis_insert_univ_subbasis.continuous_iff]
      intro s hs
      rcases hs with rfl | ⟨c, rfl⟩
      · exact isOpen_univ
      · by_cases hca : a ∈ (Iic c)ᶜ
        · have hcb : b ∈ (Iic c)ᶜ :=
            Topology.IsUpper.isUpperSet_of_isOpen isClosed_Iic.isOpen_compl hab hca
          have heq : f ⁻¹' (Iic c)ᶜ = univ := by
            ext t
            simp only [mem_preimage, mem_univ, iff_true, f]
            split_ifs
            · exact hca
            · exact hcb
          rw [heq]; exact isOpen_univ
        · by_cases hcb : b ∈ (Iic c)ᶜ
          · have heq : f ⁻¹' (Iic c)ᶜ = {(0 : unitInterval)}ᶜ := by
              ext t
              simp only [mem_preimage, mem_compl_iff, mem_singleton_iff, f]
              split_ifs with ht
              · exact iff_of_false hca (not_not.mpr ht)
              · exact iff_of_true hcb ht
            rw [heq]; exact isClosed_singleton.isOpen_compl
          · have heq : f ⁻¹' (Iic c)ᶜ = ∅ := by
              ext t
              simp only [mem_preimage, mem_empty_iff_false, iff_false, f]
              split_ifs
              · exact hca
              · exact hcb
            rw [heq]; exact isOpen_empty
    refine ⟨⟨⟨f, hf⟩, by simp only [↓reduceIte, f], by simp only [one_ne_zero, ↓reduceIte, f]⟩, ?_⟩
    rintro _ ⟨t, rfl⟩
    dsimp only [Path.coe_mk_mk, ContinuousMap.coe_mk, f]
    split_ifs
    · exact mem_Ici.mpr le_rfl
    · exact mem_Ici.mpr hab
  refine ⟨fun x ↦ ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨t, ⟨ht, _⟩, hts⟩ ↦ mem_of_superset ht hts⟩⟩⟩
  obtain ⟨U, hUs, hUo, hxU⟩ := mem_nhds_iff.mp hs
  refine ⟨Ici x, ⟨(isOpen_Ici_rightOrder x).mem_nhds (mem_Ici.mpr le_rfl),
    ⟨x, mem_Ici.mpr le_rfl, fun y hy ↦ ?_⟩⟩,
    fun y hy ↦ hUs (Topology.IsUpper.isUpperSet_of_isOpen hUo hy hxU)⟩
  obtain ⟨γ, hγ⟩ := hpath x y hy
  exact ⟨γ, fun t ↦ hγ ⟨t, rfl⟩⟩

theorem not_anticompactSpace : ¬ AnticompactSpace TopologyByExample.RightOrderIntegers := by
  intro ha
  have hfin := ha.finite_of_isCompact _
    (isCompact_Ici_rightOrder (Topology.WithUpper.toUpper (0 : ℤ)))
  have hinj : Function.Injective (fun n : ℕ ↦ Topology.WithUpper.toUpper (n : ℤ)) := fun a b h ↦ by
    have := congrArg Topology.WithUpper.ofUpper h
    change (a : ℤ) = (b : ℤ) at this
    omega
  have hsub : range (fun n : ℕ ↦ Topology.WithUpper.toUpper (n : ℤ)) ⊆
      Ici (Topology.WithUpper.toUpper (0 : ℤ)) := by
    rintro _ ⟨n, rfl⟩
    change (0 : ℤ) ≤ (n : ℤ)
    omega
  exact (infinite_range_of_injective hinj) (hfin.subset hsub)

theorem limitPointCompact :
    ∀ s : Set TopologyByExample.RightOrderIntegers, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  intro s hs
  obtain ⟨y, hy⟩ := hs.nonempty
  let x : TopologyByExample.RightOrderIntegers :=
    Topology.WithUpper.toUpper (Topology.WithUpper.ofUpper y - 1)
  refine ⟨x, accPt_iff_nhds.mpr fun U hU ↦ ?_⟩
  obtain ⟨V, hVU, hVo, hxV⟩ := mem_nhds_iff.mp hU
  have hle : x ≤ y := by
    change Topology.WithUpper.ofUpper y - 1 ≤ Topology.WithUpper.ofUpper y
    omega
  have hne : y ≠ x := fun h ↦ by
    have := congrArg Topology.WithUpper.ofUpper h
    change Topology.WithUpper.ofUpper y = Topology.WithUpper.ofUpper y - 1 at this
    omega
  exact ⟨y, ⟨hVU (Topology.IsUpper.isUpperSet_of_isOpen hVo hle hxV), hy⟩, hne⟩

theorem not_secondCategory : ¬ ¬ IsMeagre (univ : Set TopologyByExample.RightOrderIntegers) := by
  rw [not_not, isMeagre_iff_countable_union_isNowhereDense]
  refine ⟨range (fun n : ℤ ↦
      ({Topology.WithUpper.toUpper n} : Set TopologyByExample.RightOrderIntegers)),
    ?_, countable_range _, ?_⟩
  · rintro _ ⟨n, rfl⟩
    rw [IsNowhereDense]
    ext y
    simp only [mem_empty_iff_false, iff_false]
    intro hy
    obtain ⟨U, hUsub, hUo, hyU⟩ := mem_interior.mp hy
    let z : TopologyByExample.RightOrderIntegers :=
      Topology.WithUpper.toUpper (max (Topology.WithUpper.ofUpper y) (n + 1))
    have hzU : z ∈ U :=
      Topology.IsUpper.isUpperSet_of_isOpen hUo (le_max_left _ _) hyU
    have hzcl : z ∈
        closure ({Topology.WithUpper.toUpper n} : Set TopologyByExample.RightOrderIntegers) :=
      hUsub hzU
    rw [← specializes_iff_mem_closure, Topology.IsUpper.specializes_iff] at hzcl
    change max (Topology.WithUpper.ofUpper y) (n + 1) ≤ n at hzcl
    omega
  · intro x _
    exact mem_sUnion.mpr ⟨{x}, ⟨Topology.WithUpper.ofUpper x, by simp⟩, rfl⟩

theorem not_biconnectedSpace : ¬ BiconnectedSpace TopologyByExample.RightOrderIntegers := by
  intro hbi
  let A : Set TopologyByExample.RightOrderIntegers := {x | Even (Topology.WithUpper.ofUpper x)}
  let B : Set TopologyByExample.RightOrderIntegers := {x | ¬ Even (Topology.WithUpper.ofUpper x)}
  have hpre : ∀ S : Set TopologyByExample.RightOrderIntegers,
      (∀ n : ℤ, ∃ x ∈ S, n < Topology.WithUpper.ofUpper x) → IsPreconnected S := by
    intro S hS U V hUo hVo _ hSU hSV
    obtain ⟨u, _, huU⟩ := hSU
    obtain ⟨v, _, hvV⟩ := hSV
    obtain ⟨w, hwS, hwu⟩ := hS (max (Topology.WithUpper.ofUpper u) (Topology.WithUpper.ofUpper v))
    have h1 : u ≤ w := le_of_lt (lt_of_le_of_lt (le_max_left _ _) hwu)
    have h2 : v ≤ w := le_of_lt (lt_of_le_of_lt (le_max_right _ _) hwu)
    exact ⟨w, hwS, Topology.IsUpper.isUpperSet_of_isOpen hUo h1 huU,
      Topology.IsUpper.isUpperSet_of_isOpen hVo h2 hvV⟩
  have hApre : IsPreconnected A :=
    hpre A fun n ↦ ⟨Topology.WithUpper.toUpper (2 * (max n 0 + 1)),
      ⟨max n 0 + 1, by change 2 * (max n 0 + 1) = (max n 0 + 1) + (max n 0 + 1); omega⟩,
      by change n < 2 * (max n 0 + 1); omega⟩
  have hBpre : IsPreconnected B :=
    hpre B fun n ↦ ⟨Topology.WithUpper.toUpper (2 * (max n 0 + 1) + 1),
      fun ⟨k, hk⟩ ↦ by change 2 * (max n 0 + 1) + 1 = k + k at hk; omega,
      by change n < 2 * (max n 0 + 1) + 1; omega⟩
  rcases hbi.partition_subsingleton A B hApre hBpre
      (disjoint_left.mpr fun _ h1 h2 ↦ h2 h1)
      (by ext x; exact ⟨fun _ ↦ mem_univ _, fun _ ↦ em _⟩) with hAs | hBs
  · have heq := hAs (show Topology.WithUpper.toUpper 0 ∈ A from ⟨0, rfl⟩)
      (show Topology.WithUpper.toUpper 2 ∈ A from ⟨1, rfl⟩)
    have := congrArg Topology.WithUpper.ofUpper heq; change (0 : ℤ) = 2 at this; omega
  · have heq := hBs
      (show Topology.WithUpper.toUpper 1 ∈ B from
        fun ⟨k, hk⟩ ↦ by change (1 : ℤ) = k + k at hk; omega)
      (show Topology.WithUpper.toUpper 3 ∈ B from
        fun ⟨k, hk⟩ ↦ by change (3 : ℤ) = k + k at hk; omega)
    have := congrArg Topology.WithUpper.ofUpper heq; change (1 : ℤ) = 3 at this; omega

theorem not_countablyMetacompactSpace :
    ¬ CountablyMetacompactSpace TopologyByExample.RightOrderIntegers := by
  intro hcm
  let U : Set (Set TopologyByExample.RightOrderIntegers) :=
    range (fun n : ℕ ↦ (Iic (Topology.WithUpper.toUpper (-(n : ℤ))))ᶜ)
  have hUc : U.Countable := countable_range _
  have hUo : ∀ u ∈ U, IsOpen u := by rintro _ ⟨n, rfl⟩; exact isClosed_Iic.isOpen_compl
  have hUcov : ⋃₀ U = univ := by
    apply eq_univ_of_forall
    intro x
    let n : ℕ := (max 0 (-Topology.WithUpper.ofUpper x) + 1).toNat
    refine mem_sUnion.mpr ⟨(Iic (Topology.WithUpper.toUpper (-(n : ℤ))))ᶜ, ⟨n, rfl⟩, ?_⟩
    simp only [mem_compl_iff, mem_Iic]
    change ¬(Topology.WithUpper.ofUpper x ≤ -(n : ℤ))
    omega
  obtain ⟨V, hVo, hVcov, hVpf, hVref⟩ := hcm.pointFinite_refinement U hUc hUo hUcov
  have hbdd : ∀ v ∈ V, ∃ m : ℤ, ∀ x ∈ v, m < Topology.WithUpper.ofUpper x := by
    intro v hv
    obtain ⟨_, ⟨n, rfl⟩, hvu⟩ := hVref v hv
    refine ⟨-(n : ℤ), fun x hx ↦ ?_⟩
    have := hvu hx
    simp only [mem_compl_iff, mem_Iic] at this
    change ¬(Topology.WithUpper.ofUpper x ≤ -(n : ℤ)) at this
    omega
  classical
  let S : Set {v // v ∈ V} := {v | Topology.WithUpper.toUpper (0 : ℤ) ∈ v.val}
  have hSfin : S.Finite := hVpf (Topology.WithUpper.toUpper (0 : ℤ))
  have hSne : hSfin.toFinset.Nonempty := by
    obtain ⟨v, hvV, h0v⟩ := mem_sUnion.mp (hVcov ▸ mem_univ (Topology.WithUpper.toUpper (0 : ℤ)))
    exact ⟨⟨v, hvV⟩, hSfin.mem_toFinset.mpr h0v⟩
  let M : ℤ := hSfin.toFinset.inf' hSne (fun v ↦ (hbdd v.val v.property).choose)
  let x : TopologyByExample.RightOrderIntegers := Topology.WithUpper.toUpper (min 0 M)
  obtain ⟨v, hvV, hxv⟩ := mem_sUnion.mp (hVcov ▸ mem_univ x)
  have h0v : Topology.WithUpper.toUpper (0 : ℤ) ∈ v :=
    Topology.IsUpper.isUpperSet_of_isOpen (hVo v hvV) (by
      change min (0 : ℤ) M ≤ 0; exact min_le_left _ _) hxv
  have hMle : M ≤ (hbdd v hvV).choose :=
    Finset.inf'_le (f := fun w : {v // v ∈ V} ↦ (hbdd w.val w.property).choose)
      (hSfin.mem_toFinset.mpr (show (⟨v, hvV⟩ : {v // v ∈ V}) ∈ S from h0v))
  have hlt := (hbdd v hvV).choose_spec x hxv
  change (hbdd v hvV).choose < min 0 M at hlt
  omega

theorem not_fullyT4Space : ¬ FullyT4Space TopologyByExample.RightOrderIntegers := by
  intro hft4
  let U : Set (Set TopologyByExample.RightOrderIntegers) :=
    range (fun n : ℕ ↦ (Iic (Topology.WithUpper.toUpper (-(n : ℤ))))ᶜ)
  have hUo : ∀ u ∈ U, IsOpen u := by rintro _ ⟨n, rfl⟩; exact isClosed_Iic.isOpen_compl
  have hUcov : ⋃₀ U = univ := by
    apply eq_univ_of_forall
    intro x
    let n : ℕ := (max 0 (-Topology.WithUpper.ofUpper x) + 1).toNat
    refine mem_sUnion.mpr ⟨(Iic (Topology.WithUpper.toUpper (-(n : ℤ))))ᶜ, ⟨n, rfl⟩, ?_⟩
    simp only [mem_compl_iff, mem_Iic]
    change ¬(Topology.WithUpper.ofUpper x ≤ -(n : ℤ))
    omega
  obtain ⟨V, hVo, hVcov, hstar⟩ := hft4.pointStar_refinement U hUo hUcov
  obtain ⟨_, ⟨n, rfl⟩, hsub⟩ := hstar (Topology.WithUpper.toUpper (0 : ℤ))
  let x : TopologyByExample.RightOrderIntegers := Topology.WithUpper.toUpper (-(n : ℤ))
  obtain ⟨v, hvV, hxv⟩ := mem_sUnion.mp (hVcov ▸ mem_univ x)
  have h0v : Topology.WithUpper.toUpper (0 : ℤ) ∈ v :=
    Topology.IsUpper.isUpperSet_of_isOpen (hVo v hvV) (by
      change -(n : ℤ) ≤ 0; omega) hxv
  have hxu : x ∈ (Iic (Topology.WithUpper.toUpper (-(n : ℤ))))ᶜ := hsub v hvV h0v hxv
  exact hxu (mem_Iic.mpr le_rfl)

end RightOrderIntegers

/-! ### 4. `CrossFan` -/

namespace CrossFan

open TopologyByExample.CrossFan

private theorem isOpen_singleton_pt (i : ℕ) (j : ℕ → ℕ) :
    IsOpen ({pt i j} : Set TopologyByExample.CrossFan) := by
  simp only [isOpen_iff, mem_singleton_iff, reduceCtorEq, pt.injEq, not_and, IsEmpty.forall_iff,
      and_self]

private theorem card_nat_arrow_nat : Cardinal.mk (ℕ → ℕ) = Cardinal.continuum := by
  simp only [Cardinal.mk_arrow, Cardinal.mk_nat, Cardinal.lift_aleph0]
  apply le_antisymm
  · calc (Cardinal.aleph0 : Cardinal.{0}) ^ Cardinal.aleph0 ≤
          (2 ^ Cardinal.aleph0) ^ Cardinal.aleph0 :=
        Cardinal.power_le_power_right (Cardinal.cantor Cardinal.aleph0).le
      _ = 2 ^ (Cardinal.aleph0 * Cardinal.aleph0) := by rw [← Cardinal.power_mul]
      _ = 2 ^ Cardinal.aleph0 := by rw [Cardinal.aleph0_mul_aleph0]
      _ = Cardinal.continuum := Cardinal.two_power_aleph0
  · rw [← Cardinal.two_power_aleph0]
    exact Cardinal.power_le_power_right Cardinal.natCast_le_aleph0

theorem cardinality_c : Cardinal.mk TopologyByExample.CrossFan = Cardinal.continuum := by
  apply le_antisymm
  · let f : TopologyByExample.CrossFan → Option (Option (ℕ × (ℕ → ℕ)))
      | p => none
      | q => some none
      | pt i j => some (some (i, j))
    have hf : Function.Injective f := by
      rintro (a | a | ⟨i1, j1⟩) (b | b | ⟨i2, j2⟩) h
      · rfl
      · cases h
      · cases h
      · cases h
      · rfl
      · cases h
      · cases h
      · cases h
      · cases h; rfl
    calc Cardinal.mk TopologyByExample.CrossFan ≤
          Cardinal.mk (Option (Option (ℕ × (ℕ → ℕ)))) := Cardinal.mk_le_of_injective hf
      _ = 1 + (1 + Cardinal.aleph0 * Cardinal.mk (ℕ → ℕ)) := by simp only [Cardinal.mk_option,
          Cardinal.mk_prod, Cardinal.lift_eq_id, Cardinal.mk_eq_aleph0, id_eq, Cardinal.mk_pi,
          Cardinal.prod_const, Cardinal.aleph0_power_aleph0, Cardinal.aleph0_mul_continuum,
          add_comm]
      _ = 1 + (1 + Cardinal.aleph0 * Cardinal.continuum) := by rw [card_nat_arrow_nat]
      _ = 1 + (1 + Cardinal.continuum) := by
        rw [Cardinal.mul_eq_right Cardinal.aleph0_le_continuum Cardinal.aleph0_le_continuum
          Cardinal.aleph0_ne_zero]
      _ = Cardinal.continuum := by
        have h1c : (1 : Cardinal.{0}) ≤ Cardinal.continuum :=
          Cardinal.one_le_aleph0.trans Cardinal.aleph0_le_continuum
        rw [Cardinal.add_eq_right Cardinal.aleph0_le_continuum h1c,
          Cardinal.add_eq_right Cardinal.aleph0_le_continuum h1c]
  · have hinj : Function.Injective (fun j : ℕ → ℕ ↦ pt 0 j) := fun _ _ h ↦ (pt.inj h).2
    rw [← card_nat_arrow_nat]
    exact Cardinal.mk_le_of_injective hinj

theorem scatteredSpace : ScatteredSpace TopologyByExample.CrossFan := by
  refine ⟨fun s hs ↦ ?_⟩
  by_contra hne
  have hno_pt : ∀ i j, pt i j ∉ s := fun i j hmem ↦ by
    obtain ⟨y, ⟨hy, _⟩, hyne⟩ := accPt_iff_nhds.mp (hs (pt i j) hmem)
      {pt i j} ((isOpen_singleton_pt i j).mem_nhds rfl)
    exact hyne (mem_singleton_iff.mp hy)
  obtain ⟨x, hx⟩ := ne_empty_iff_nonempty.mp hne
  cases x with
  | pt i j => exact hno_pt i j hx
  | p =>
    have hU : IsOpen ({q}ᶜ : Set TopologyByExample.CrossFan) := isClosed_singleton.isOpen_compl
    obtain ⟨y, ⟨hy, hys⟩, hyne⟩ := accPt_iff_nhds.mp (hs p hx) {q}ᶜ (hU.mem_nhds (by simp))
    cases y with
    | p => exact hyne rfl
    | q => exact hy rfl
    | pt i j => exact hno_pt i j hys
  | q =>
    have hU : IsOpen ({p}ᶜ : Set TopologyByExample.CrossFan) := isClosed_singleton.isOpen_compl
    obtain ⟨y, ⟨hy, hys⟩, hyne⟩ := accPt_iff_nhds.mp (hs q hx) {p}ᶜ (hU.mem_nhds (by simp))
    cases y with
    | q => exact hyne rfl
    | p => exact hy rfl
    | pt i j => exact hno_pt i j hys

theorem not_preconnectedSpace : ¬ PreconnectedSpace TopologyByExample.CrossFan := by
  intro hpc
  have hclopen : IsClopen ({pt 0 (fun _ ↦ 0)} : Set TopologyByExample.CrossFan) :=
    ⟨isClosed_singleton, isOpen_singleton_pt 0 (fun _ ↦ 0)⟩
  rcases (preconnectedSpace_iff_clopen.mp hpc) _ hclopen with h | h
  · exact (singleton_nonempty (pt 0 (fun _ ↦ 0))).ne_empty h
  · have : p ∈ ({pt 0 (fun _ ↦ 0)} : Set TopologyByExample.CrossFan) := h ▸ mem_univ p
    cases this

theorem not_locallyConnectedSpace : ¬ LocallyConnectedSpace TopologyByExample.CrossFan := by
  intro hlc
  have hUo : IsOpen (connectedComponent (p : TopologyByExample.CrossFan)) :=
    isOpen_connectedComponent
  have hpU : p ∈ connectedComponent (p : TopologyByExample.CrossFan) := mem_connectedComponent
  obtain ⟨j, hj⟩ := ((isOpen_iff.mp hUo).1 hpU 0).exists_notMem
  have hmem : pt 0 j ∈ connectedComponent (p : TopologyByExample.CrossFan) := not_not.mp hj
  have hclopen : IsClopen ({pt 0 j} : Set TopologyByExample.CrossFan) :=
    ⟨isClosed_singleton, isOpen_singleton_pt 0 j⟩
  rcases isPreconnected_iff_subset_of_disjoint_closed.mp isPreconnected_connectedComponent
      {pt 0 j} {pt 0 j}ᶜ hclopen.isClosed hclopen.isOpen.isClosed_compl
      (by simp) (by simp) with h | h
  · have : p ∈ ({pt 0 j} : Set TopologyByExample.CrossFan) := h hpU
    cases this
  · exact h hmem rfl

theorem not_ccc :
    ¬ ∀ S : Set (Set TopologyByExample.CrossFan),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro hccc
  let S : Set (Set TopologyByExample.CrossFan) := range (fun j : ℕ → ℕ ↦ ({pt 0 j} : Set _))
  have hSc : S.Countable := hccc S (by
    rintro _ ⟨j, rfl⟩
    exact ⟨isOpen_singleton_pt 0 j, singleton_nonempty _⟩) (by
    rintro _ ⟨j1, rfl⟩ _ ⟨j2, rfl⟩ hne
    change Disjoint ({pt 0 j1} : Set TopologyByExample.CrossFan) {pt 0 j2}
    rw [disjoint_singleton]
    intro h
    exact hne (congrArg (fun x : TopologyByExample.CrossFan ↦ ({x} : Set _)) h))
  have hinj : Function.Injective (fun j : ℕ → ℕ ↦ ({pt 0 j} : Set TopologyByExample.CrossFan)) :=
    fun j1 j2 h ↦ (pt.inj (singleton_injective h)).2
  have : Countable S := hSc.to_subtype
  have : Countable (ℕ → ℕ) :=
    Function.Injective.countable (f := fun j : ℕ → ℕ ↦ (⟨{pt 0 j}, ⟨j, rfl⟩⟩ : S))
      (fun j1 j2 h ↦ hinj (congrArg Subtype.val h))
  have hle : Cardinal.mk (ℕ → ℕ) ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0
  rw [card_nat_arrow_nat] at hle
  exact Cardinal.aleph0_lt_continuum.not_ge hle

theorem sigmaCompactSpace : SigmaCompactSpace TopologyByExample.CrossFan := by
  let K : ℕ → Set TopologyByExample.CrossFan
    | 0 => {q}
    | n + 1 => insert p (range (pt n))
  refine ⟨⟨K, ?_, ?_⟩⟩
  · intro n
    cases n with
    | zero => exact isCompact_singleton
    | succ n =>
      rw [isCompact_iff_finite_subcover]
      intro ι U hUo hcov
      obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (mem_insert p _))
      have hfin : {j : ℕ → ℕ | pt n j ∉ U i₀}.Finite :=
        (isOpen_iff.mp (hUo i₀)).1 hi₀ n
      have hcov_rem : ∀ j ∈ {j : ℕ → ℕ | pt n j ∉ U i₀}, ∃ i : ι, pt n j ∈ U i := fun j _ ↦
        mem_iUnion.mp (hcov (mem_insert_of_mem p ⟨j, rfl⟩))
      classical
      let F : Finset ι := insert i₀ (hfin.toFinset.image fun j ↦
        if hj : j ∈ {j | pt n j ∉ U i₀} then (hcov_rem j hj).choose else i₀)
      refine ⟨F, fun x hx ↦ ?_⟩
      simp only [mem_iUnion]
      rcases hx with rfl | ⟨j, rfl⟩
      · exact ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
      · by_cases hmem : pt n j ∈ U i₀
        · exact ⟨i₀, Finset.mem_insert_self _ _, hmem⟩
        · have hj : j ∈ {j | pt n j ∉ U i₀} := hmem
          refine ⟨(hcov_rem j hj).choose, Finset.mem_insert_of_mem ?_, (hcov_rem j hj).choose_spec⟩
          exact Finset.mem_image.mpr ⟨j, hfin.mem_toFinset.mpr hj, by simp only [hj, ↓reduceDIte]⟩
  · apply eq_univ_of_forall
    rintro (_ | _ | ⟨i, j⟩)
    · exact mem_iUnion.mpr ⟨1, mem_insert p _⟩
    · exact mem_iUnion.mpr ⟨0, rfl⟩
    · exact mem_iUnion.mpr ⟨i + 1, mem_insert_of_mem p ⟨j, rfl⟩⟩

theorem paracompactSpace : ParacompactSpace TopologyByExample.CrossFan := by
  classical
  refine ⟨fun ι U hUo hUcov ↦ ?_⟩
  obtain ⟨ip, hip⟩ := mem_iUnion.mp (hUcov ▸ mem_univ p)
  obtain ⟨iq, hiq⟩ := mem_iUnion.mp (hUcov ▸ mem_univ q)
  let R : Set TopologyByExample.CrossFan := (U ip ∪ U iq)ᶜ
  have hRo : IsOpen Rᶜ := by
    rw [compl_compl]
    exact (hUo ip).union (hUo iq)
  have hR_not_p : p ∉ R := fun h ↦ h (Or.inl hip)
  have hR_not_q : q ∉ R := fun h ↦ h (Or.inr hiq)
  let β := Option (Option R)
  let V : β → Set TopologyByExample.CrossFan
    | none => U ip
    | some none => U iq
    | some (some x) => {x.val}
  refine ⟨β, V, ?_, ?_, ?_, ?_⟩
  · rintro (_ | _ | ⟨x, hx⟩)
    · exact hUo ip
    · exact hUo iq
    · cases x with
      | p => exact (hR_not_p hx).elim
      | q => exact (hR_not_q hx).elim
      | pt i j => exact isOpen_singleton_pt i j
  · apply eq_univ_of_forall
    intro x
    by_cases hx : x ∈ U ip ∪ U iq
    · rcases hx with h | h
      · exact mem_iUnion.mpr ⟨none, h⟩
      · exact mem_iUnion.mpr ⟨some none, h⟩
    · exact mem_iUnion.mpr ⟨some (some ⟨x, hx⟩), rfl⟩
  · intro x
    cases x with
    | p =>
      refine ⟨Rᶜ, hRo.mem_nhds hR_not_p, ?_⟩
      refine ((finite_singleton (none : β)).insert (some none)).subset ?_
      rintro (_ | _ | ⟨y, hy⟩) hne
      · exact mem_insert_of_mem _ rfl
      · exact mem_insert _ _
      · exfalso
        obtain ⟨z, hz1, hz2⟩ := hne
        rw [mem_singleton_iff] at hz1
        subst hz1
        exact hz2 hy
    | q =>
      refine ⟨Rᶜ, hRo.mem_nhds hR_not_q, ?_⟩
      refine ((finite_singleton (none : β)).insert (some none)).subset ?_
      rintro (_ | _ | ⟨y, hy⟩) hne
      · exact mem_insert_of_mem _ rfl
      · exact mem_insert _ _
      · exfalso
        obtain ⟨z, hz1, hz2⟩ := hne
        rw [mem_singleton_iff] at hz1
        subst hz1
        exact hz2 hy
    | pt i j =>
      refine ⟨{pt i j}, (isOpen_singleton_pt i j).mem_nhds rfl, ?_⟩
      by_cases hmem : pt i j ∈ R
      · refine (((finite_singleton (none : β)).insert (some none)).insert
            (some (some ⟨pt i j, hmem⟩))).subset ?_
        rintro (_ | _ | ⟨y, hy⟩) hne
        · exact mem_insert_of_mem _ (mem_insert_of_mem _ rfl)
        · exact mem_insert_of_mem _ (mem_insert _ _)
        · obtain ⟨z, hz1, hz2⟩ := hne
          rw [mem_singleton_iff] at hz1 hz2
          have : y = pt i j := hz1.symm.trans hz2
          subst this
          exact mem_insert _ _
      · refine ((finite_singleton (none : β)).insert (some none)).subset ?_
        rintro (_ | _ | ⟨y, hy⟩) hne
        · exact mem_insert_of_mem _ rfl
        · exact mem_insert _ _
        · exfalso
          obtain ⟨z, hz1, hz2⟩ := hne
          rw [mem_singleton_iff] at hz1 hz2
          have : y = pt i j := hz1.symm.trans hz2
          subst this
          exact hmem hy
  · rintro (_ | _ | ⟨x, hx⟩)
    · exact ⟨ip, subset_rfl⟩
    · exact ⟨iq, subset_rfl⟩
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hUcov ▸ mem_univ x)
      exact ⟨i, singleton_subset_iff.mpr hi⟩

theorem not_pseudocompactSpace : ¬ PseudocompactSpace TopologyByExample.CrossFan := by
  classical
  intro hpc
  let D : Set TopologyByExample.CrossFan := range (fun n : ℕ ↦ pt n (fun _ ↦ n))
  have hDcompl_open : IsOpen Dᶜ := by
    rw [isOpen_iff]
    constructor
    · intro _ i
      refine (finite_singleton (fun _ : ℕ ↦ i)).subset fun j hj ↦ ?_
      obtain ⟨n, hn⟩ := not_not.mp hj
      have h1 := (pt.inj hn).1
      have h2 := (pt.inj hn).2
      subst h1
      exact h2.symm
    · intro _ j
      refine (finite_singleton (j 0)).subset fun i hi ↦ ?_
      obtain ⟨n, hn⟩ := not_not.mp hi
      have h1 := (pt.inj hn).1
      have h2 := (pt.inj hn).2
      have h0 : n = j 0 := congrFun h2 0
      exact h1.symm.trans h0
  let f : TopologyByExample.CrossFan → ℝ := fun x ↦
    match x with
    | pt i j => if j = fun _ ↦ i then (i : ℝ) else 0
    | _ => 0
  have hf : Continuous f := by
    rw [continuous_iff_continuousAt]
    intro x
    cases x with
    | p =>
      exact continuousAt_const.congr (Filter.eventually_of_mem (hDcompl_open.mem_nhds (by
        rintro ⟨n, hn⟩; cases hn)) fun y hy ↦ by
        cases y with
        | p | q => rfl
        | pt i j =>
          dsimp only [f]
          split_ifs with h
          · exfalso; subst h; exact hy ⟨i, rfl⟩
          · rfl)
    | q =>
      exact continuousAt_const.congr (Filter.eventually_of_mem (hDcompl_open.mem_nhds (by
        rintro ⟨n, hn⟩; cases hn)) fun y hy ↦ by
        cases y with
        | p | q => rfl
        | pt i j =>
          dsimp only [f]
          split_ifs with h
          · exfalso; subst h; exact hy ⟨i, rfl⟩
          · rfl)
    | pt i j =>
      exact continuousAt_const.congr (Filter.eventually_of_mem
        ((isOpen_singleton_pt i j).mem_nhds rfl) fun y hy ↦ by rw [mem_singleton_iff.mp hy])
  obtain ⟨⟨M, hM⟩, _⟩ := hpc.bddAbove_and_bddBelow_range ⟨f, hf⟩
  obtain ⟨n, hn⟩ := exists_nat_gt M
  have hle : (n : ℝ) ≤ M := hM ⟨pt n (fun _ ↦ n), by simp [f]⟩
  linarith

theorem not_weaklyLocallyCompactSpace :
    ¬ WeaklyLocallyCompactSpace TopologyByExample.CrossFan := by
  intro hwlc
  obtain ⟨K, hKc, hKnhds⟩ := hwlc.exists_compact_mem_nhds p
  obtain ⟨U, hUK, hUo, hpU⟩ := mem_nhds_iff.mp hKnhds
  obtain ⟨R, C, hRf, hCf, hcov⟩ := exists_finite_cover hKc.isCountablyCompact
  obtain ⟨i, hi⟩ := hRf.exists_notMem
  have hfin : (C ∪ {j : ℕ → ℕ | pt i j ∉ U}).Finite :=
    hCf.union ((isOpen_iff.mp hUo).1 hpU i)
  obtain ⟨j, hj⟩ := hfin.exists_notMem
  have hjU : pt i j ∈ U := not_not.mp fun h ↦ hj (Or.inr h)
  rcases hcov i j (hUK hjU) with hiR | hjC
  · exact hi hiR
  · exact hj (Or.inl hjC)

theorem not_locallyRelativelyCompactSpace :
    ¬ LocallyRelativelyCompactSpace TopologyByExample.CrossFan := by
  intro hlrc
  obtain ⟨U, hUo, hpU, hKc⟩ := hlrc.exists_isOpen_isCompact_closure p
  obtain ⟨R, C, hRf, hCf, hcov⟩ := exists_finite_cover hKc.isCountablyCompact
  obtain ⟨i, hi⟩ := hRf.exists_notMem
  have hfin : (C ∪ {j : ℕ → ℕ | pt i j ∉ U}).Finite :=
    hCf.union ((isOpen_iff.mp hUo).1 hpU i)
  obtain ⟨j, hj⟩ := hfin.exists_notMem
  have hjU : pt i j ∈ U := not_not.mp fun h ↦ hj (Or.inr h)
  rcases hcov i j (subset_closure hjU) with hiR | hjC
  · exact hi hiR
  · exact hj (Or.inl hjC)

theorem semiregularSpace : SemiregularSpace TopologyByExample.CrossFan := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ hs ▸ isOpen_interior) ?_⟩
  intro x W hxW hWo
  cases x with
  | pt i j =>
    refine ⟨{pt i j}, ?_, rfl, singleton_subset_iff.mpr hxW⟩
    change interior (closure ({pt i j} : Set TopologyByExample.CrossFan)) = {pt i j}
    rw [isClosed_singleton.closure_eq, (isOpen_singleton_pt i j).interior_eq]
  | p =>
    let j₀ : ℕ → ℕ := fun _ ↦ 0
    let U : Set TopologyByExample.CrossFan := (W \ {q}) \ range (fun i ↦ pt i j₀)
    have hUo : IsOpen U := by
      rw [isOpen_iff]
      refine ⟨fun _ i ↦ ?_, fun hq ↦ (hq.1.2 rfl).elim⟩
      refine (((isOpen_iff.mp hWo).1 hxW i).insert j₀).subset fun j hj ↦ ?_
      by_cases hjj : j = j₀
      · exact mem_insert_iff.mpr (Or.inl hjj)
      · refine mem_insert_of_mem _ fun hW ↦ hj ⟨⟨hW, by simp⟩, ?_⟩
        rintro ⟨i', hi'⟩
        exact hjj (pt.inj hi').2.symm
    have hpU : p ∈ U := ⟨⟨hxW, by simp⟩, by rintro ⟨i, hi⟩; cases hi⟩
    refine ⟨U, ?_, hpU, fun y hy ↦ hy.1.1⟩
    change interior (closure U) = U
    apply subset_antisymm
    · intro y hy
      by_cases hyU : y ∈ U
      · exact hyU
      · exfalso
        cases y with
        | pt i j =>
          have hcl := interior_subset hy
          obtain ⟨z, hz1, hz2⟩ := mem_closure_iff.mp hcl _ (isOpen_singleton_pt i j) rfl
          rw [mem_singleton_iff.mp hz1] at hz2
          exact hyU hz2
        | p => exact hyU hpU
        | q =>
          obtain ⟨V, hVsub, hVo, hqV⟩ := mem_interior.mp hy
          obtain ⟨i, hi⟩ := ((isOpen_iff.mp hVo).2 hqV j₀).exists_notMem
          have hmem : pt i j₀ ∈ closure U := hVsub (not_not.mp hi)
          obtain ⟨z, hz1, hz2⟩ := mem_closure_iff.mp hmem _ (isOpen_singleton_pt i j₀) rfl
          rw [mem_singleton_iff.mp hz1] at hz2
          exact hz2.2 ⟨i, rfl⟩
    · exact interior_maximal subset_closure hUo
  | q =>
    let U : Set TopologyByExample.CrossFan := (W \ {p}) \ range (pt 0)
    have hUo : IsOpen U := by
      rw [isOpen_iff]
      refine ⟨fun hp ↦ (hp.1.2 rfl).elim, fun _ j ↦ ?_⟩
      refine (((isOpen_iff.mp hWo).2 hxW j).insert 0).subset fun i hi ↦ ?_
      by_cases hi0 : i = 0
      · exact mem_insert_iff.mpr (Or.inl hi0)
      · refine mem_insert_of_mem _ fun hW ↦ hi ⟨⟨hW, by simp⟩, ?_⟩
        rintro ⟨j', hj'⟩
        exact hi0 (pt.inj hj').1.symm
    have hqU : q ∈ U := ⟨⟨hxW, by simp⟩, by rintro ⟨j, hj⟩; cases hj⟩
    refine ⟨U, ?_, hqU, fun y hy ↦ hy.1.1⟩
    change interior (closure U) = U
    apply subset_antisymm
    · intro y hy
      by_cases hyU : y ∈ U
      · exact hyU
      · exfalso
        cases y with
        | pt i j =>
          have hcl := interior_subset hy
          obtain ⟨z, hz1, hz2⟩ := mem_closure_iff.mp hcl _ (isOpen_singleton_pt i j) rfl
          rw [mem_singleton_iff.mp hz1] at hz2
          exact hyU hz2
        | q => exact hyU hqU
        | p =>
          obtain ⟨V, hVsub, hVo, hpV⟩ := mem_interior.mp hy
          obtain ⟨j, hj⟩ := ((isOpen_iff.mp hVo).1 hpV 0).exists_notMem
          have hmem : pt 0 j ∈ closure U := hVsub (not_not.mp hj)
          obtain ⟨z, hz1, hz2⟩ := mem_closure_iff.mp hmem _ (isOpen_singleton_pt 0 j) rfl
          rw [mem_singleton_iff.mp hz1] at hz2
          exact hz2.2 ⟨j, rfl⟩
    · exact interior_maximal subset_closure hUo

theorem not_extremallyDisconnected : ¬ ExtremallyDisconnected TopologyByExample.CrossFan := by
  intro hed
  let j₀ : ℕ → ℕ := fun _ ↦ 0
  let U : Set TopologyByExample.CrossFan := ({q}ᶜ : Set _) \ range (fun i ↦ pt i j₀)
  have hUo : IsOpen U := by
    rw [isOpen_iff]
    refine ⟨fun _ i ↦ (finite_singleton j₀).subset fun j hj ↦ ?_, fun hq ↦ (hq.1 rfl).elim⟩
    by_contra hne
    exact hj ⟨by simp, fun ⟨i', hi'⟩ ↦ hne (pt.inj hi').2.symm⟩
  have hqcl : q ∈ closure U := by
    rw [mem_closure_iff]
    intro V hVo hqV
    have hfin (i : ℕ) : ({j : ℕ → ℕ | pt i j ∉ U}).Finite :=
      (isOpen_iff.mp hUo).1 ⟨by simp, by rintro ⟨k, hk⟩; cases hk⟩ i
    choose f hf using fun i ↦ (((hfin i).insert j₀).image (fun j ↦ j i)).exists_notMem
    obtain ⟨i, hi⟩ := ((isOpen_iff.mp hVo).2 hqV f).exists_notMem
    have hfU : pt i f ∈ U := by
      by_contra hnot
      exact hf i ⟨f, mem_insert_of_mem _ hnot, rfl⟩
    exact ⟨pt i f, not_not.mp hi, hfU⟩
  have hclo : IsOpen (closure U) := hed.open_closure U hUo
  obtain ⟨i, hi⟩ := ((isOpen_iff.mp hclo).2 hqcl j₀).exists_notMem
  obtain ⟨z, hz1, hz2⟩ := mem_closure_iff.mp (not_not.mp hi) _ (isOpen_singleton_pt i j₀) rfl
  rw [mem_singleton_iff.mp hz1] at hz2
  exact hz2.2 ⟨i, rfl⟩

end CrossFan

/-! ### 5. General `DoubleJones` transfer lemmas & `BernsteinNiemytzkiCorkscrew` -/

section DoubleJonesHelpers

open TopologyByExample.DoubleJones

theorem doubleJones_separableSpace {Y : Type*} [TopologicalSpace Y] [Nonempty Y]
    [SeparableSpace Y] (d : Data Y) : SeparableSpace (Space d) := by
  obtain ⟨D, hDc, hDd⟩ := TopologicalSpace.exists_countable_dense Y
  refine ⟨⟨⋃ n : ℤ, d.chart n '' D, countable_iUnion fun _ ↦ hDc.image _, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo hUne
  obtain ⟨x, hxU⟩ := hUne
  have hlevel : ∃ n : ℤ, (d.chart n ⁻¹' U).Nonempty := by
    cases x with
    | point k y =>
      obtain ⟨p, hp⟩ := d.surjective_quotient (.point k y)
      cases p with
      | layer n z =>
        refine ⟨n, z, ?_⟩
        change d.chart n z ∈ U
        have heq : d.chart n z = d.quotient (.layer n z) := rfl
        rw [heq, hp]
        exact hxU
      | neg => cases hp
      | pos => cases hp
    | neg =>
      obtain ⟨N, hN⟩ := (d.isOpen_iff.mp hUo).2.1 hxU
      obtain ⟨y⟩ := ‹Nonempty Y›
      exact ⟨N, y, hN N le_rfl y⟩
    | pos =>
      obtain ⟨N, hN⟩ := (d.isOpen_iff.mp hUo).2.2 hxU
      obtain ⟨y⟩ := ‹Nonempty Y›
      exact ⟨N, y, hN N le_rfl y⟩
  obtain ⟨n, y, hy⟩ := hlevel
  obtain ⟨z, hzU, hzD⟩ :=
    hDd.inter_open_nonempty (d.chart n ⁻¹' U) ((d.isOpen_iff.mp hUo).1 n) ⟨y, hy⟩
  exact ⟨d.chart n z, hzU, mem_iUnion.mpr ⟨n, z, hzD, rfl⟩⟩

theorem doubleJones_deleted_separableSpace {Y : Type*} [TopologicalSpace Y] [Nonempty Y]
    [SeparableSpace Y] (d : Data Y) : SeparableSpace (Data.DeletedSpace d) := by
  have : SeparableSpace (Space d) := doubleJones_separableSpace d
  have hopen : IsOpen ({Space.neg}ᶜ : Set (Space d)) :=
    d.isClosed_singleton_neg.isOpen_compl
  obtain ⟨D, hDc, hDd⟩ := TopologicalSpace.exists_countable_dense (Space d)
  refine ⟨⟨Subtype.val ⁻¹' D, hDc.preimage Subtype.val_injective, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨x, hxU⟩
  have hUo' : IsOpen ((Subtype.val : Data.DeletedSpace d → Space d) '' U) :=
    hopen.isOpenEmbedding_subtypeVal.isOpenMap U hUo
  obtain ⟨z, ⟨w, hwU, rfl⟩, hzD⟩ := hDd.inter_open_nonempty _ hUo' ⟨x.val, x, hxU, rfl⟩
  exact ⟨w, hwU, hzD⟩

theorem doubleJones_firstCountableTopology {Y : Type*} [TopologicalSpace Y]
    [FirstCountableTopology Y] (d : Data Y) : FirstCountableTopology (Space d) := by
  classical
  refine ⟨fun x ↦ ?_⟩
  cases x with
  | pos =>
    have hbas : (𝓝 (Space.pos : Space d)).HasBasis (fun _ : ℤ ↦ True) d.upperTail := by
      refine ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨N, _, hNs⟩ ↦ mem_of_superset (d.upperTail_mem_nhds N) hNs⟩⟩
      obtain ⟨U, hUs, hUo, hposU⟩ := mem_nhds_iff.mp hs
      obtain ⟨N, hN⟩ := (d.isOpen_iff.mp hUo).2.2 hposU
      refine ⟨N, trivial, fun z hz ↦ hUs ?_⟩
      rcases hz with rfl | hz
      · exact hposU
      · obtain ⟨n, hn, y, rfl⟩ := mem_iUnion₂.mp hz
        exact hN n hn y
    exact hbas.isCountablyGenerated
  | neg =>
    have hbas : (𝓝 (Space.neg : Space d)).HasBasis (fun _ : ℤ ↦ True) d.lowerTail := by
      refine ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨N, _, hNs⟩ ↦ mem_of_superset (d.lowerTail_mem_nhds N) hNs⟩⟩
      obtain ⟨U, hUs, hUo, hnegU⟩ := mem_nhds_iff.mp hs
      obtain ⟨N, hN⟩ := (d.isOpen_iff.mp hUo).2.1 hnegU
      refine ⟨N, trivial, fun z hz ↦ hUs ?_⟩
      rcases hz with rfl | hz
      · exact hnegU
      · obtain ⟨n, hn, y, rfl⟩ := mem_iUnion₂.mp hz
        exact hN n hn y
    exact hbas.isCountablyGenerated
  | point k y =>
    -- Use `d.quotient : Raw Y → Space d` being closed with finite fibres.
    obtain ⟨B, hB⟩ := (𝓝 y).exists_antitone_basis
    let F : Set ℤ := {n : ℤ | d.slot n y = k}
    have hFfin : F.Finite := by
      have hfib := d.finite_fibre (.point k y)
      refine hfib.preimage (f := fun n : ℤ ↦ Raw.layer n y) (fun a _ b _ h ↦ ?_) |>.subset ?_
      · cases h; rfl
      · intro n hn
        change d.quotient (Raw.layer n y) = Space.point k y
        change Space.point (d.slot n y) y = Space.point k y
        rw [hn]
    let W (m : ℕ) : Set (Space d) :=
      (d.quotient '' (⋃ n ∈ F, Raw.layer n '' interior (B m))ᶜ)ᶜ
    have hWmem (m : ℕ) : W m ∈ 𝓝 (Space.point k y : Space d) := by
      have hVopen : IsOpen (⋃ n ∈ F, Raw.layer n '' interior (B m)) :=
        isOpen_biUnion fun n _ ↦ Raw.isOpenMap_layer n _ isOpen_interior
      have hWopen : IsOpen (W m) := (d.isClosedMap _ hVopen.isClosed_compl).isOpen_compl
      refine hWopen.mem_nhds ?_
      intro ⟨p, hp, hpeq⟩
      cases p with
      | neg => cases hpeq
      | pos => cases hpeq
      | layer n z =>
        have hzeq := Space.point.inj hpeq
        have hzy : z = y := hzeq.2
        subst hzy
        have hnF : n ∈ F := hzeq.1
        exact hp (mem_biUnion hnF ⟨z, mem_interior_iff_mem_nhds.mpr (hB.mem m), rfl⟩)
    have hbas : (𝓝 (Space.point k y : Space d)).HasBasis (fun _ : ℕ ↦ True) W := by
      refine ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨m, _, hms⟩ ↦ mem_of_superset (hWmem m) hms⟩⟩
      obtain ⟨U, hUs, hUo, hxyU⟩ := mem_nhds_iff.mp hs
      have hpre : ∀ n ∈ F, ∃ m : ℕ, B m ⊆ d.chart n ⁻¹' U := fun n hn ↦ by
        have hmem : d.chart n ⁻¹' U ∈ 𝓝 y :=
          ((d.isOpen_iff.mp hUo).1 n).mem_nhds (show d.chart n y ∈ U by
            change Space.point (d.slot n y) y ∈ U
            rw [hn]
            exact hxyU)
        exact (hB.mem_iff.mp hmem).imp fun m hm ↦ hm
      let M : ℕ := hFfin.toFinset.sup fun n ↦
        if hn : n ∈ F then (hpre n hn).choose else 0
      refine ⟨M, trivial, fun z hz ↦ hUs ?_⟩
      obtain ⟨p, rfl⟩ := d.surjective_quotient z
      by_contra hnot
      apply hz
      refine ⟨p, ?_, rfl⟩
      intro hp
      obtain ⟨n, hnF, w, hw, rfl⟩ := mem_iUnion₂.mp hp
      have hle : (hpre n hnF).choose ≤ M := by
        have hmem_fin : n ∈ hFfin.toFinset := hFfin.mem_toFinset.mpr hnF
        have hsup := Finset.le_sup
          (f := fun n ↦ if hn : n ∈ F then (hpre n hn).choose else 0) hmem_fin
        simpa only [ge_iff_le, hnF, ↓reduceDIte] using hsup
      exact hnot ((hpre n hnF).choose_spec (hB.antitone hle (interior_subset hw)))
    exact hbas.isCountablyGenerated

theorem doubleJones_not_countablyParacompactSpace {Y : Type*} [TopologicalSpace Y]
    (d : Data Y) (h : ¬ CountablyParacompactSpace Y) : ¬ CountablyParacompactSpace (Space d) := by
  intro hcp
  apply h
  have hc := d.closedEmbedding_chart 0
  refine ⟨fun U hUc hUo hUcov ↦ ?_⟩
  let f := d.chart 0
  have hcl : IsClosed (range f) := hc.isClosed_range
  let extU (u : Set Y) : Set (Space d) := (f '' uᶜ)ᶜ
  have hextUo : ∀ u ∈ U, IsOpen (extU u) := fun u hu ↦
    (hc.isClosedMap _ (hUo u hu).isClosed_compl).isOpen_compl
  have hpre : ∀ u : Set Y, f ⁻¹' extU u = u := fun u ↦ by
    ext y
    simp only [mem_preimage, extU, mem_compl_iff, mem_image]
    constructor
    · intro hnot
      by_contra hy
      exact hnot ⟨y, hy, rfl⟩
    · rintro hy ⟨z, hz, hzy⟩
      exact hz (hc.injective hzy ▸ hy)
  let U' : Set (Set (Space d)) := insert (range f)ᶜ (extU '' U)
  have hU'c : U'.Countable := (hUc.image _).insert _
  have hU'o : ∀ w ∈ U', IsOpen w := by
    rintro w (rfl | ⟨u, hu, rfl⟩)
    · exact hcl.isOpen_compl
    · exact hextUo u hu
  have hU'cov : ⋃₀ U' = univ := by
    apply eq_univ_of_forall
    intro x
    by_cases hx : x ∈ range f
    · obtain ⟨y, rfl⟩ := hx
      obtain ⟨u, huU, hyu⟩ := mem_sUnion.mp (hUcov ▸ mem_univ y)
      exact mem_sUnion.mpr ⟨extU u, Or.inr ⟨u, huU, rfl⟩, by rw [← mem_preimage, hpre]; exact hyu⟩
    · exact mem_sUnion.mpr ⟨(range f)ᶜ, Or.inl rfl, hx⟩
  obtain ⟨V, hVo, hVcov, hVlf, hVref⟩ := hcp.locallyFinite_refinement U' hU'c hU'o hU'cov
  let V' : Set (Set Y) := (fun v ↦ f ⁻¹' v) '' {v ∈ V | (f ⁻¹' v).Nonempty}
  refine ⟨V', ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨v, ⟨hvV, _⟩, rfl⟩
    exact (hVo v hvV).preimage hc.continuous
  · apply eq_univ_of_forall
    intro y
    obtain ⟨v, hvV, hyV⟩ := mem_sUnion.mp (hVcov ▸ mem_univ (f y))
    exact mem_sUnion.mpr ⟨f ⁻¹' v, ⟨v, ⟨hvV, y, hyV⟩, rfl⟩, hyV⟩
  · intro y
    obtain ⟨W, hWnhds, hWfin⟩ := hVlf (f y)
    refine ⟨f ⁻¹' W, hc.continuous.continuousAt.preimage_mem_nhds hWnhds, ?_⟩
    classical
    refine (hWfin.image (fun v : V ↦ f ⁻¹' v.val)).preimage
      (Subtype.val_injective.injOn) |>.subset ?_
    rintro ⟨w, ⟨v, ⟨hvV, hne⟩, rfl⟩⟩ hmeet
    refine ⟨⟨v, hvV⟩, ?_, rfl⟩
    obtain ⟨z, hzv, hzW⟩ := hmeet
    exact ⟨f z, hzv, hzW⟩
  · rintro _ ⟨v, ⟨hvV, ⟨y, hyv⟩⟩, rfl⟩
    obtain ⟨w, hwU', hvw⟩ := hVref v hvV
    rcases hwU' with rfl | ⟨u, huU, rfl⟩
    · exact (hvw hyv (mem_range_self y)).elim
    · refine ⟨u, huU, fun z hzv ↦ ?_⟩
      have := hvw hzv
      rwa [← mem_preimage, hpre] at this

theorem doubleJones_deleted_not_countablyParacompactSpace {Y : Type*} [TopologicalSpace Y]
    (d : Data Y) (h : ¬ CountablyParacompactSpace Y) :
    ¬ CountablyParacompactSpace (Data.DeletedSpace d) := by
  intro hcp
  apply h
  let f : Y → Data.DeletedSpace d := fun y ↦ ⟨d.chart 0 y, by simp [Data.chart]⟩
  have hfc : Continuous f := (d.continuous_chart 0).subtype_mk _
  have hfi : Function.Injective f := fun a b hab ↦
    (d.closedEmbedding_chart 0).injective (congrArg Subtype.val hab)
  have hcl_map : IsClosedMap f := fun s hs ↦ by
    have heq : f '' s = Subtype.val ⁻¹' (d.chart 0 '' s) := by
      ext ⟨x, hx⟩
      simp only [mem_image, mem_preimage, f]
      constructor
      · rintro ⟨y, hys, hyx⟩
        exact ⟨y, hys, congrArg Subtype.val hyx⟩
      · rintro ⟨y, hys, hyx⟩
        exact ⟨y, hys, Subtype.ext hyx⟩
    rw [heq]
    exact ((d.closedEmbedding_chart 0).isClosedMap s hs).preimage continuous_subtypeVal
  have hcl : IsClosed (range f) := by
    rw [← image_univ]
    exact hcl_map univ isClosed_univ
  refine ⟨fun U hUc hUo hUcov ↦ ?_⟩
  let extU (u : Set Y) : Set (Data.DeletedSpace d) := (f '' uᶜ)ᶜ
  have hextUo : ∀ u ∈ U, IsOpen (extU u) := fun u hu ↦
    (hcl_map _ (hUo u hu).isClosed_compl).isOpen_compl
  have hpre : ∀ u : Set Y, f ⁻¹' extU u = u := fun u ↦ by
    ext y
    simp only [mem_preimage, extU, mem_compl_iff, mem_image]
    constructor
    · intro hnot
      by_contra hy
      exact hnot ⟨y, hy, rfl⟩
    · rintro hy ⟨z, hz, hzy⟩
      exact hz (hfi hzy ▸ hy)
  let U' : Set (Set (Data.DeletedSpace d)) := insert (range f)ᶜ (extU '' U)
  have hU'c : U'.Countable := (hUc.image _).insert _
  have hU'o : ∀ w ∈ U', IsOpen w := by
    rintro w (rfl | ⟨u, hu, rfl⟩)
    · exact hcl.isOpen_compl
    · exact hextUo u hu
  have hU'cov : ⋃₀ U' = univ := by
    apply eq_univ_of_forall
    intro x
    by_cases hx : x ∈ range f
    · obtain ⟨y, rfl⟩ := hx
      obtain ⟨u, huU, hyu⟩ := mem_sUnion.mp (hUcov ▸ mem_univ y)
      exact mem_sUnion.mpr ⟨extU u, Or.inr ⟨u, huU, rfl⟩, by rw [← mem_preimage, hpre]; exact hyu⟩
    · exact mem_sUnion.mpr ⟨(range f)ᶜ, Or.inl rfl, hx⟩
  obtain ⟨V, hVo, hVcov, hVlf, hVref⟩ := hcp.locallyFinite_refinement U' hU'c hU'o hU'cov
  let V' : Set (Set Y) := (fun v ↦ f ⁻¹' v) '' {v ∈ V | (f ⁻¹' v).Nonempty}
  refine ⟨V', ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨v, ⟨hvV, _⟩, rfl⟩
    exact (hVo v hvV).preimage hfc
  · apply eq_univ_of_forall
    intro y
    obtain ⟨v, hvV, hyV⟩ := mem_sUnion.mp (hVcov ▸ mem_univ (f y))
    exact mem_sUnion.mpr ⟨f ⁻¹' v, ⟨v, ⟨hvV, y, hyV⟩, rfl⟩, hyV⟩
  · intro y
    obtain ⟨W, hWnhds, hWfin⟩ := hVlf (f y)
    refine ⟨f ⁻¹' W, hfc.continuousAt.preimage_mem_nhds hWnhds, ?_⟩
    classical
    refine (hWfin.image (fun v : V ↦ f ⁻¹' v.val)).preimage
      (Subtype.val_injective.injOn) |>.subset ?_
    rintro ⟨w, ⟨v, ⟨hvV, hne⟩, rfl⟩⟩ hmeet
    refine ⟨⟨v, hvV⟩, ?_, rfl⟩
    obtain ⟨z, hzv, hzW⟩ := hmeet
    exact ⟨f z, hzv, hzW⟩
  · rintro _ ⟨v, ⟨hvV, ⟨y, hyv⟩⟩, rfl⟩
    obtain ⟨w, hwU', hvw⟩ := hVref v hvV
    rcases hwU' with rfl | ⟨u, huU, rfl⟩
    · exact (hvw hyv (mem_range_self y)).elim
    · refine ⟨u, huU, fun z hzv ↦ ?_⟩
      have := hvw hzv
      rwa [← mem_preimage, hpre] at this

end DoubleJonesHelpers

namespace BernsteinNiemytzkiCorkscrew

open TopologyByExample.BernsteinNiemytzkiCorkscrew

private theorem card_niemytzki : Cardinal.mk Niemytzki = Cardinal.continuum := by
  apply le_antisymm
  · calc Cardinal.mk Niemytzki ≤ Cardinal.mk (ℝ × ℝ) :=
        Cardinal.mk_le_of_injective Niemytzki.toPlane_injective
      _ = Cardinal.continuum * Cardinal.continuum := by simp only [Cardinal.mk_prod,
          Cardinal.lift_eq_id, Cardinal.mk_real, id_eq, Cardinal.continuum_mul_self]
      _ = Cardinal.continuum := Cardinal.mul_eq_self Cardinal.aleph0_le_continuum
  · rw [← Cardinal.mk_real]
    exact Cardinal.mk_le_of_injective axisPt_injective

theorem card_space : Cardinal.mk Space = Cardinal.continuum := by
  apply le_antisymm
  · let f : Space → Option (Option (ℤ × Niemytzki))
      | .neg => none
      | .pos => some none
      | .point k y => some (some (k, y))
    have hf : Function.Injective f := by
      rintro (_ | _ | ⟨k1, y1⟩) (_ | _ | ⟨k2, y2⟩) h
      · rfl
      · cases h
      · cases h
      · cases h
      · rfl
      · cases h
      · cases h
      · cases h
      · cases h; rfl
    have h1c : (1 : Cardinal.{0}) ≤ Cardinal.continuum :=
      Cardinal.one_le_aleph0.trans Cardinal.aleph0_le_continuum
    calc Cardinal.mk Space ≤ Cardinal.mk (Option (Option (ℤ × Niemytzki))) :=
          Cardinal.mk_le_of_injective hf
      _ = 1 + (1 + Cardinal.aleph0 * Cardinal.mk Niemytzki) := by
          simp only [Cardinal.mk_option, Cardinal.mk_prod, Cardinal.lift_eq_id,
              Cardinal.mk_eq_aleph0, id_eq, add_comm]
      _ = 1 + (1 + Cardinal.aleph0 * Cardinal.continuum) := by rw [card_niemytzki]
      _ = 1 + (1 + Cardinal.continuum) := by
          rw [Cardinal.mul_eq_right Cardinal.aleph0_le_continuum Cardinal.aleph0_le_continuum
            Cardinal.aleph0_ne_zero]
      _ = Cardinal.continuum := by
          rw [Cardinal.add_eq_right Cardinal.aleph0_le_continuum h1c,
            Cardinal.add_eq_right Cardinal.aleph0_le_continuum h1c]
  · rw [← card_niemytzki]
    exact Cardinal.mk_le_of_injective (gluing.closedEmbedding_chart 0).injective

theorem card_deleted : Cardinal.mk Deleted = Cardinal.continuum := by
  apply le_antisymm
  · rw [← card_space]
    exact Cardinal.mk_subtype_le _
  · rw [← card_niemytzki]
    exact Cardinal.mk_le_of_injective
      (f := fun y : Niemytzki ↦ (⟨gluing.chart 0 y, by simp [DoubleJones.Data.chart]⟩ : Deleted))
      fun a b h ↦ (gluing.closedEmbedding_chart 0).injective (congrArg Subtype.val h)

theorem separableSpace : SeparableSpace Space :=
  doubleJones_separableSpace gluing

theorem deleted_separableSpace : SeparableSpace Deleted :=
  doubleJones_deleted_separableSpace gluing

theorem firstCountableTopology : FirstCountableTopology Space :=
  doubleJones_firstCountableTopology gluing

theorem deleted_firstCountableTopology : FirstCountableTopology Deleted := by
  have : FirstCountableTopology Space := firstCountableTopology
  exact inferInstance

theorem not_countablyParacompactSpace : ¬ CountablyParacompactSpace Space :=
  doubleJones_not_countablyParacompactSpace gluing Niemytzki.not_countablyParacompactSpace

theorem deleted_not_countablyParacompactSpace : ¬ CountablyParacompactSpace Deleted :=
  doubleJones_deleted_not_countablyParacompactSpace gluing Niemytzki.not_countablyParacompactSpace

private noncomputable def unboundedFun : Space → ℝ
  | .point k w =>
    if k = 0 then |w.toPlane.1| * max 0 (1 - 2 * |w.toPlane.2 - 1|) else 0
  | _ => 0

private theorem unboundedFun_chart (j : ℤ) (w : Niemytzki) :
    unboundedFun (gluing.chart j w) =
      if j = 0 then |w.toPlane.1| * max 0 (1 - 2 * |w.toPlane.2 - 1|) else 0 := by
  change (if gluing.slot j w = 0 then _ else 0) = _
  by_cases hw0 : w.toPlane.2 = 0
  · have hmax : max (0 : ℝ) (1 - 2 * |w.toPlane.2 - 1|) = 0 := by
      rw [hw0]; norm_num
    simp only [hmax, mul_zero, ite_self]
  · have hwH : w ∉ gluing.H := by
      rintro ⟨x, -, rfl⟩; exact hw0 (by simp only [Niemytzki.toPlane_axisPt])
    have hwK : w ∉ gluing.K := by
      rintro ⟨x, -, rfl⟩; exact hw0 (by simp only [Niemytzki.toPlane_axisPt])
    simp only [DoubleJones.Data.slot, hwH, ↓reduceIte, hwK]

private theorem continuous_unboundedFun : Continuous unboundedFun := by
  refine continuous_def.mpr fun U hU ↦
    gluing.isOpen_iff.mpr ⟨fun j ↦ ?_, fun h0 ↦ ⟨-1, fun j hj w ↦ ?_⟩,
      fun h0 ↦ ⟨1, fun j hj w ↦ ?_⟩⟩
  · have hc : Continuous (fun w : Niemytzki ↦
        if j = 0 then |w.toPlane.1| * max 0 (1 - 2 * |w.toPlane.2 - 1|) else 0) := by
      by_cases hj : j = 0
      · simp only [hj, ↓reduceIte]
        have h1 : Continuous (fun w : Niemytzki ↦ w.toPlane.1) :=
          continuous_fst.comp Niemytzki.continuous_toPlane
        have h2 : Continuous (fun w : Niemytzki ↦ w.toPlane.2) :=
          continuous_snd.comp Niemytzki.continuous_toPlane
        exact (continuous_abs.comp h1).mul
          (continuous_const.max (continuous_const.sub
            (continuous_const.mul (continuous_abs.comp (h2.sub continuous_const)))))
      · simp only [hj, ↓reduceIte]; exact continuous_const
    have heq : unboundedFun ∘ gluing.chart j =
        fun w ↦ if j = 0 then |w.toPlane.1| * max 0 (1 - 2 * |w.toPlane.2 - 1|) else 0 :=
      funext (unboundedFun_chart j)
    change IsOpen ((unboundedFun ∘ gluing.chart j) ⁻¹' U)
    rw [heq]
    exact hU.preimage hc
  · change unboundedFun (gluing.chart j w) ∈ U
    rw [unboundedFun_chart]
    have hj' : j ≠ 0 := by omega
    simpa only [hj', ↓reduceIte] using (show (0 : ℝ) ∈ U from h0)
  · change unboundedFun (gluing.chart j w) ∈ U
    rw [unboundedFun_chart]
    have hj' : j ≠ 0 := by omega
    simpa only [hj', ↓reduceIte] using (show (0 : ℝ) ∈ U from h0)

theorem not_pseudocompactSpace : ¬ PseudocompactSpace Space := by
  intro hpc
  obtain ⟨⟨M, hM⟩, _⟩ := hpc.bddAbove_and_bddBelow_range ⟨unboundedFun, continuous_unboundedFun⟩
  obtain ⟨n, hn⟩ := exists_nat_gt M
  let w : Niemytzki := Niemytzki.ofPlane ((n : ℝ), 1)
  have hw : w.toPlane = ((n : ℝ), 1) := Niemytzki.toPlane_ofPlane zero_le_one
  have hval : unboundedFun (gluing.chart 0 w) = (n : ℝ) := by
    rw [unboundedFun_chart]
    simp only [↓reduceIte, hw, abs_of_nonneg (Nat.cast_nonneg (α := ℝ) n), sub_self, abs_zero,
        mul_zero, sub_zero, zero_le_one, sup_of_le_right, mul_one]
  have hle : (n : ℝ) ≤ M := hM ⟨gluing.chart 0 w, hval⟩
  linarith

theorem deleted_not_pseudocompactSpace : ¬ PseudocompactSpace Deleted := by
  intro hpc
  let f : C(Deleted, ℝ) :=
    ⟨fun x ↦ unboundedFun x.val, continuous_unboundedFun.comp continuous_subtypeVal⟩
  obtain ⟨⟨M, hM⟩, _⟩ := hpc.bddAbove_and_bddBelow_range f
  obtain ⟨n, hn⟩ := exists_nat_gt M
  let w : Niemytzki := Niemytzki.ofPlane ((n : ℝ), 1)
  have hw : w.toPlane = ((n : ℝ), 1) := Niemytzki.toPlane_ofPlane zero_le_one
  let x : Deleted := ⟨gluing.chart 0 w, by simp [DoubleJones.Data.chart]⟩
  have hval : f x = (n : ℝ) := by
    change unboundedFun (gluing.chart 0 w) = (n : ℝ)
    rw [unboundedFun_chart]
    simp only [↓reduceIte, hw, abs_of_nonneg (Nat.cast_nonneg (α := ℝ) n), sub_self, abs_zero,
        mul_zero, sub_zero, zero_le_one, sup_of_le_right, mul_one]
  have hle : (n : ℝ) ≤ M := hM ⟨x, hval⟩
  linarith

private abbrev UpperBox : Set (ℝ × ℝ) := Ioo (0 : ℝ) 1 ×ˢ Ioo (1 : ℝ) 2

private noncomputable def upperOpenEmb : UpperBox → Space :=
  fun p ↦ gluing.chart 0 (Niemytzki.ofPlane p.val)

private theorem isOpenEmbedding_upperOpenEmb : IsOpenEmbedding upperOpenEmb := by
  let g : UpperBox → Niemytzki := fun p ↦ Niemytzki.ofPlane p.val
  have hg_cont : Continuous g := by
    refine continuous_iff_continuousAt.mpr fun p ↦ ?_
    have hpos : (0 : ℝ) < p.val.2 := lt_trans zero_lt_one p.property.2.1
    exact (Niemytzki.continuousAt_ofPlane hpos).comp continuous_subtypeVal.continuousAt
  have hg_inj : Function.Injective g := by
    intro a b hab
    have ha : (0 : ℝ) ≤ a.val.2 := (lt_trans zero_lt_one a.property.2.1).le
    have hb : (0 : ℝ) ≤ b.val.2 := (lt_trans zero_lt_one b.property.2.1).le
    have h1 : a.val = b.val := by
      simpa [g, Niemytzki.toPlane_ofPlane ha, Niemytzki.toPlane_ofPlane hb] using
        congrArg Niemytzki.toPlane hab
    exact Subtype.ext h1
  have hg_open : IsOpenMap g := by
    intro U hUo
    let V : Set (ℝ × ℝ) := Subtype.val '' U
    have hVo : IsOpen V := (isOpen_Ioo.prod isOpen_Ioo).isOpenEmbedding_subtypeVal.isOpenMap U hUo
    have hVpos : ∀ q ∈ V, 0 < q.2 := by
      rintro _ ⟨p, _, rfl⟩; exact lt_trans zero_lt_one p.property.2.1
    have heq : g '' U = Niemytzki.toPlane ⁻¹' V := by
      ext w
      constructor
      · rintro ⟨p, hpU, rfl⟩
        have hnn : (0 : ℝ) ≤ p.val.2 := (lt_trans zero_lt_one p.property.2.1).le
        exact ⟨p, hpU, (Niemytzki.toPlane_ofPlane hnn).symm⟩
      · rintro ⟨p, hpU, hpw⟩
        refine ⟨p, hpU, ?_⟩
        change Niemytzki.ofPlane p.val = w
        rw [hpw, Niemytzki.ofPlane_toPlane]
    rw [heq]
    exact Niemytzki.isOpen_preimage_toPlane hVo hVpos
  have hcont : Continuous upperOpenEmb := (gluing.continuous_chart 0).comp hg_cont
  have hinj : Function.Injective upperOpenEmb :=
    (gluing.closedEmbedding_chart 0).injective.comp hg_inj
  have hopen : IsOpenMap upperOpenEmb := by
    intro U hUo
    have heq : upperOpenEmb '' U = gluing.chart 0 '' (g '' U) := image_comp _ _ _
    rw [heq]
    refine gluing.isOpen_chart_image (hg_open U hUo) ?_ ?_ 0
    · refine disjoint_left.mpr fun w hwU hwH ↦ ?_
      obtain ⟨p, _, rfl⟩ := hwU
      obtain ⟨x, _, hx⟩ := hwH
      have hnn : (0 : ℝ) ≤ p.val.2 := (lt_trans zero_lt_one p.property.2.1).le
      have h2 := congrArg (fun z : Niemytzki ↦ z.toPlane.2) hx
      simp only [g, Niemytzki.toPlane_ofPlane hnn, Niemytzki.toPlane_axisPt] at h2
      linarith [p.property.2.1]
    · refine disjoint_left.mpr fun w hwU hwK ↦ ?_
      obtain ⟨p, _, rfl⟩ := hwU
      obtain ⟨x, _, hx⟩ := hwK
      have hnn : (0 : ℝ) ≤ p.val.2 := (lt_trans zero_lt_one p.property.2.1).le
      have h2 := congrArg (fun z : Niemytzki ↦ z.toPlane.2) hx
      simp only [g, Niemytzki.toPlane_ofPlane hnn, Niemytzki.toPlane_axisPt] at h2
      linarith [p.property.2.1]
  exact .of_continuous_injective_isOpenMap hcont hinj hopen

private theorem not_isMeagre_of_isOpenEmbedding {α β : Type*} [TopologicalSpace α]
    [TopologicalSpace β] [Nonempty α] [BaireSpace α] {f : α → β} (hf : IsOpenEmbedding f) :
    ¬ IsMeagre (univ : Set β) := by
  intro hm
  rw [isMeagre_iff_countable_union_isNowhereDense] at hm
  obtain ⟨S, hSnd, hSc, hcov⟩ := hm
  have hmα : IsMeagre (univ : Set α) := by
    rw [isMeagre_iff_countable_union_isNowhereDense]
    refine ⟨(fun s ↦ f ⁻¹' s) '' S, ?_, hSc.image _, ?_⟩
    · rintro _ ⟨s, hs, rfl⟩
      rw [IsNowhereDense]
      ext x
      simp only [mem_empty_iff_false, iff_false]
      intro hx
      obtain ⟨U, hUsub, hUo, hxU⟩ := mem_interior.mp hx
      have hsub : f '' U ⊆ closure s := by
        rintro _ ⟨y, hyU, rfl⟩
        exact hf.continuous.closure_preimage_subset s (hUsub hyU)
      have hfU : f x ∈ interior (closure s) :=
        mem_interior.mpr ⟨f '' U, hsub, hf.isOpenMap U hUo, mem_image_of_mem f hxU⟩
      rw [hSnd s hs] at hfU
      exact hfU
    · intro x _
      obtain ⟨s, hsS, hxs⟩ := mem_sUnion.mp (hcov (mem_univ (f x)))
      exact mem_sUnion.mpr ⟨f ⁻¹' s, ⟨s, hsS, rfl⟩, hxs⟩
  have hco : (univ : Set α) ∈ residual α := Filter.univ_mem
  have hmeag : (univ : Set α)ᶜ ∈ residual α := by
    simpa only [compl_univ, IsMeagre] using hmα
  have hemp : (∅ : Set α) ∈ residual α := by
    simpa only [compl_univ, subset_univ, inf_of_le_right] using Filter.inter_mem hco hmeag
  have hne : (∅ : Set α).Nonempty := (dense_of_mem_residual hemp).nonempty
  exact hne.ne_empty rfl

theorem secondCategory : ¬ IsMeagre (univ : Set Space) := by
  have : Nonempty UpperBox :=
    ⟨⟨(1 / 2, 3 / 2), ⟨by norm_num, by norm_num⟩, ⟨by norm_num, by norm_num⟩⟩⟩
  have : BaireSpace UpperBox := (isOpen_Ioo.prod isOpen_Ioo).baireSpace
  exact not_isMeagre_of_isOpenEmbedding isOpenEmbedding_upperOpenEmb

theorem deleted_secondCategory : ¬ IsMeagre (univ : Set Deleted) := by
  have : Nonempty UpperBox :=
    ⟨⟨(1 / 2, 3 / 2), ⟨by norm_num, by norm_num⟩, ⟨by norm_num, by norm_num⟩⟩⟩
  have : BaireSpace UpperBox := (isOpen_Ioo.prod isOpen_Ioo).baireSpace
  let f : UpperBox → Deleted :=
    fun p ↦ ⟨upperOpenEmb p, by simp [upperOpenEmb, DoubleJones.Data.chart]⟩
  have hf : IsOpenEmbedding f := by
    refine .of_continuous_injective_isOpenMap
      (isOpenEmbedding_upperOpenEmb.continuous.subtype_mk _)
      (fun a b h ↦ isOpenEmbedding_upperOpenEmb.injective (congrArg Subtype.val h))
      fun U hUo ↦ ?_
    have heq : f '' U = Subtype.val ⁻¹' (upperOpenEmb '' U) := by
      ext ⟨x, hx⟩
      simp only [mem_image, mem_preimage, f]
      exact ⟨fun ⟨p, hp, hpx⟩ ↦ ⟨p, hp, congrArg Subtype.val hpx⟩,
        fun ⟨p, hp, hpx⟩ ↦ ⟨p, hp, Subtype.ext hpx⟩⟩
    rw [heq]
    exact (isOpenEmbedding_upperOpenEmb.isOpenMap U hUo).preimage continuous_subtypeVal
  exact not_isMeagre_of_isOpenEmbedding hf

private theorem not_hasCountableDispersionSet_of_emb {X : Type*} [TopologicalSpace X]
    {f : UpperBox → X} (hfc : Continuous f) (hfi : Function.Injective f) :
    ¬ HasCountableDispersionSet X := by
  intro hcds
  obtain ⟨D, hDc, hDt⟩ := hcds.exists_set
  let D' : Set UpperBox := f ⁻¹' D
  have hD'c : D'.Countable := hDc.preimage hfi
  have h2c : ((fun p : UpperBox ↦ p.val.2) '' D').Countable := hD'c.image _
  have hIoo2_unc : ¬ (Ioo (1 : ℝ) 2).Countable := by
    intro hc
    have hle : Cardinal.mk (Ioo (1 : ℝ) 2) ≤ Cardinal.aleph0 :=
      Cardinal.le_aleph0_iff_set_countable.mpr hc
    rw [Cardinal.mk_Ioo_real (by norm_num : (1 : ℝ) < 2)] at hle
    exact Cardinal.aleph0_lt_continuum.not_ge hle
  have hex3 : (Ioo (1 : ℝ) 2 \ ((fun p : UpperBox ↦ p.val.2) '' D')).Nonempty := by
    by_contra h
    rw [Set.not_nonempty_iff_eq_empty, sdiff_eq_empty] at h
    exact hIoo2_unc (h2c.mono h)
  obtain ⟨y0, hy0I, hy0⟩ := hex3
  let γ : Ioo (0 : ℝ) 1 → UpperBox := fun x ↦ ⟨(x.val, y0), x.property, hy0I⟩
  have hγc : Continuous γ :=
    (continuous_subtypeVal.prodMk continuous_const).subtype_mk _
  have hIoo_conn : IsPreconnected (univ : Set (Ioo (0 : ℝ) 1)) := by
    have hemb : IsInducing (Subtype.val : Ioo (0 : ℝ) 1 → ℝ) := IsInducing.subtypeVal
    rw [← hemb.isPreconnected_image, image_univ, Subtype.range_val]
    exact isPreconnected_Ioo
  have hSconn : IsPreconnected (range (f ∘ γ)) := by
    rw [← image_univ]
    exact hIoo_conn.image (f ∘ γ) (hfc.comp hγc).continuousOn
  have hSsub : range (f ∘ γ) ⊆ Dᶜ := by
    rintro _ ⟨x, rfl⟩ hxD
    exact hy0 ⟨γ x, hxD, rfl⟩
  have hsub := hDt _ hSsub hSconn
  let x1 : Ioo (0 : ℝ) 1 := ⟨1 / 3, by norm_num, by norm_num⟩
  let x2 : Ioo (0 : ℝ) 1 := ⟨2 / 3, by norm_num, by norm_num⟩
  have heq := hsub ⟨x1, rfl⟩ ⟨x2, rfl⟩
  have hval : (1 / 3 : ℝ) = 2 / 3 := congrArg (fun p : UpperBox ↦ p.val.1) (hfi heq)
  norm_num at hval

theorem not_hasCountableDispersionSet : ¬ HasCountableDispersionSet Space :=
  not_hasCountableDispersionSet_of_emb isOpenEmbedding_upperOpenEmb.continuous
    isOpenEmbedding_upperOpenEmb.injective

theorem deleted_not_hasCountableDispersionSet : ¬ HasCountableDispersionSet Deleted := by
  let f : UpperBox → Deleted :=
    fun p ↦ ⟨upperOpenEmb p, by simp [upperOpenEmb, DoubleJones.Data.chart]⟩
  exact not_hasCountableDispersionSet_of_emb (f := f)
    (isOpenEmbedding_upperOpenEmb.continuous.subtype_mk _)
    (fun a b h ↦ isOpenEmbedding_upperOpenEmb.injective (congrArg Subtype.val h))

end BernsteinNiemytzkiCorkscrew

/-! ### 6. `MillerCorkscrewAttachments` -/

namespace MillerCorkscrewAttachments

open TopologyByExample.S2MillerRefinements

private theorem card_ratNiemytzki_le : Cardinal.mk RatNiemytzki ≤ Cardinal.continuum := by
  calc Cardinal.mk RatNiemytzki ≤ Cardinal.mk Niemytzki := Cardinal.mk_subtype_le _
    _ ≤ Cardinal.mk (ℝ × ℝ) := Cardinal.mk_le_of_injective Niemytzki.toPlane_injective
    _ = Cardinal.continuum * Cardinal.continuum := by simp only [Cardinal.mk_prod,
        Cardinal.lift_eq_id, Cardinal.mk_real, id_eq, Cardinal.continuum_mul_self]
    _ = Cardinal.continuum := Cardinal.mul_eq_self Cardinal.aleph0_le_continuum

private theorem card_ratNiemytzkiCorkscrew_le :
    Cardinal.mk RatNiemytzkiCorkscrew ≤ Cardinal.continuum := by
  let f : RatNiemytzkiCorkscrew → Option (Option (ℤ × RatNiemytzki))
    | .neg => none
    | .pos => some none
    | .point k y => some (some (k, y))
  have hf : Function.Injective f := by
    rintro (_ | _ | ⟨k1, y1⟩) (_ | _ | ⟨k2, y2⟩) h
    · rfl
    · cases h
    · cases h
    · cases h
    · rfl
    · cases h
    · cases h
    · cases h
    · cases h; rfl
  have h1c : (1 : Cardinal.{0}) ≤ Cardinal.continuum :=
    Cardinal.one_le_aleph0.trans Cardinal.aleph0_le_continuum
  calc Cardinal.mk RatNiemytzkiCorkscrew ≤
        Cardinal.mk (Option (Option (ℤ × RatNiemytzki))) := Cardinal.mk_le_of_injective hf
    _ = 1 + (1 + Cardinal.aleph0 * Cardinal.mk RatNiemytzki) := by simp only [Cardinal.mk_option,
        Cardinal.mk_prod, Cardinal.lift_eq_id, Cardinal.mk_eq_aleph0, id_eq, add_comm]
    _ ≤ 1 + (1 + Cardinal.aleph0 * Cardinal.continuum) := by
        gcongr
        exact card_ratNiemytzki_le
    _ = 1 + (1 + Cardinal.continuum) := by
        rw [Cardinal.mul_eq_right Cardinal.aleph0_le_continuum Cardinal.aleph0_le_continuum
          Cardinal.aleph0_ne_zero]
    _ = Cardinal.continuum := by
        rw [Cardinal.add_eq_right Cardinal.aleph0_le_continuum h1c,
          Cardinal.add_eq_right Cardinal.aleph0_le_continuum h1c]

private theorem card_deletedRatNiemytzkiCorkscrew_le :
    Cardinal.mk DeletedRatNiemytzkiCorkscrew ≤ Cardinal.continuum :=
  (Cardinal.mk_subtype_le _).trans card_ratNiemytzkiCorkscrew_le

private theorem not_countablyParacompactSpace_ratNiemytzki :
    ¬ CountablyParacompactSpace RatNiemytzki := by
  let A : Set RatNiemytzki := range RatNiemytzki.axisPt
  have hAc : IsClosed A := by
    simpa only [image_univ] using RatNiemytzki.isClosed_axisPt_image univ
  have hAd : DiscreteTopology A := by
    rw [discreteTopology_iff_isOpen_singleton]
    rintro ⟨p, x, rfl⟩
    let W : Set RatNiemytzki :=
      Subtype.val ⁻¹' (insert (Niemytzki.axisPt x) (Niemytzki.disc x 1))
    have hWo : IsOpen W :=
      (Niemytzki.isOpen_insert_disc x one_pos).preimage continuous_subtypeVal
    refine isOpen_induced_iff.mpr ⟨W, hWo, ?_⟩
    ext ⟨q, y, rfl⟩
    simp only [mem_preimage, mem_singleton_iff, W]
    constructor
    · rintro (h1 | h2)
      · exact Subtype.ext (Subtype.ext h1)
      · exact (Niemytzki.notMem_disc_of_mem_axis (by simp [Niemytzki.axis]) h2).elim
    · intro h
      have h' : (RatNiemytzki.axisPt y).val = (RatNiemytzki.axisPt x).val :=
        congrArg (fun z : A ↦ z.val.val) h
      exact Or.inl h'
  have hAcard : Cardinal.continuum ≤ Cardinal.mk A := by
    rw [← Cardinal.mk_real]
    exact Cardinal.mk_le_of_injective
      (f := fun x : ℝ ↦ (⟨RatNiemytzki.axisPt x, x, rfl⟩ : A))
      fun a b h ↦ RatNiemytzki.axisPt_injective (congrArg Subtype.val h)
  have : DiscreteTopology A := hAd
  exact hAc.not_countablyParacompactSpace_of_continuum_le_mk hAcard

variable (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)

theorem millerRat_card : Cardinal.mk (MillerRatNiemytzki hCH) = Cardinal.continuum :=
  CorkscrewMillerMainClosures.millerAttach_card_eq_continuum card_ratNiemytzkiCorkscrew_le

theorem millerRat_separableSpace : SeparableSpace (MillerRatNiemytzki hCH) :=
  CorkscrewMillerMainClosures.millerAttach_separableSpace

theorem millerRat_firstCountableTopology : FirstCountableTopology (MillerRatNiemytzki hCH) := by
  have : FirstCountableTopology RatNiemytzkiCorkscrew := doubleJones_firstCountableTopology _
  exact CorkscrewMillerMainClosures.millerAttach_firstCountableTopology

theorem millerRat_not_sequentiallyDiscreteSpace :
    ¬ SequentiallyDiscreteSpace (MillerRatNiemytzki hCH) :=
  CorkscrewMillerMainClosures.millerAttach_not_sequentiallyDiscreteSpace

theorem millerRat_not_pseudocompactSpace : ¬ PseudocompactSpace (MillerRatNiemytzki hCH) :=
  CorkscrewMillerMainClosures.millerAttach_not_pseudocompactSpace

theorem millerRat_hasCountableDispersionSet :
    HasCountableDispersionSet (MillerRatNiemytzki hCH) :=
  CorkscrewMillerMainClosures.millerAttach_hasCountableDispersionSet

theorem millerRat_not_countablyParacompactSpace :
    ¬ CountablyParacompactSpace (MillerRatNiemytzki hCH) :=
  CorkscrewMillerMainClosures.millerAttach_not_countablyParacompactSpace
    (doubleJones_not_countablyParacompactSpace _ not_countablyParacompactSpace_ratNiemytzki)

theorem millerDeletedRat_card :
    Cardinal.mk (MillerDeletedRatNiemytzki hCH) = Cardinal.continuum :=
  CorkscrewMillerMainClosures.millerAttach_card_eq_continuum card_deletedRatNiemytzkiCorkscrew_le

theorem millerDeletedRat_separableSpace : SeparableSpace (MillerDeletedRatNiemytzki hCH) :=
  CorkscrewMillerMainClosures.millerAttach_separableSpace

theorem millerDeletedRat_firstCountableTopology :
    FirstCountableTopology (MillerDeletedRatNiemytzki hCH) := by
  have : FirstCountableTopology RatNiemytzkiCorkscrew := doubleJones_firstCountableTopology _
  have : FirstCountableTopology DeletedRatNiemytzkiCorkscrew := inferInstance
  exact CorkscrewMillerMainClosures.millerAttach_firstCountableTopology

theorem millerDeletedRat_not_sequentiallyDiscreteSpace :
    ¬ SequentiallyDiscreteSpace (MillerDeletedRatNiemytzki hCH) :=
  CorkscrewMillerMainClosures.millerAttach_not_sequentiallyDiscreteSpace

theorem millerDeletedRat_not_pseudocompactSpace :
    ¬ PseudocompactSpace (MillerDeletedRatNiemytzki hCH) :=
  CorkscrewMillerMainClosures.millerAttach_not_pseudocompactSpace

theorem millerDeletedRat_hasCountableDispersionSet :
    HasCountableDispersionSet (MillerDeletedRatNiemytzki hCH) :=
  CorkscrewMillerMainClosures.millerAttach_hasCountableDispersionSet

theorem millerDeletedRat_not_countablyParacompactSpace :
    ¬ CountablyParacompactSpace (MillerDeletedRatNiemytzki hCH) :=
  CorkscrewMillerMainClosures.millerAttach_not_countablyParacompactSpace
    (doubleJones_deleted_not_countablyParacompactSpace _ not_countablyParacompactSpace_ratNiemytzki)

end MillerCorkscrewAttachments

/-! ### 7. General `MillerConeBlowUp` transfer lemmas & `MillerPowerBlowUps` -/

section MillerConeBlowUpHelpers

variable {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1}
variable {D : Type} [TopologicalSpace D] [Nonempty D] [SeparableSpace D]

theorem millerConeBlowUp_separableSpace : SeparableSpace (MillerConeBlowUp hCH D) := by
  have : SeparableSpace ({MillerConeBlowUp.basePt hCH}ᶜ : Set MillerBiconnectedSet) := inferInstance
  obtain ⟨S, hSc, hSd⟩ :=
    TopologicalSpace.exists_countable_dense
      ({MillerConeBlowUp.basePt hCH}ᶜ : Set MillerBiconnectedSet)
  refine ⟨⟨MillerConeBlowUp.graph (hCH := hCH) (D := D) '' S, hSc.image _, ?_⟩⟩
  rw [dense_iff_closure_eq]
  have hcl : closure (MillerConeBlowUp.graph (hCH := hCH) (D := D) '' S) ⊇
      range (MillerConeBlowUp.graph (hCH := hCH) (D := D)) := by
    rintro _ ⟨x, rfl⟩
    have hxcl : x ∈ closure S := hSd x
    exact image_closure_subset_closure_image
      MillerConeBlowUp.isOpenEmbedding_graph.continuous ⟨x, hxcl, rfl⟩
  exact subset_antisymm (subset_univ _) (by
    rw [← (MillerConeBlowUp.denseRange_graph (hCH := hCH) (D := D)).closure_eq]
    exact closure_minimal hcl isClosed_closure)

theorem millerConeBlowUp_not_countablyTightSpace (h : ¬ CountablyTightSpace D) :
    ¬ CountablyTightSpace (MillerConeBlowUp hCH D) := by
  intro hct
  apply h
  refine ⟨fun s x hx ↦ ?_⟩
  have hf := MillerConeBlowUp.isClosedEmbedding_fibre (hCH := hCH) (D := D)
  have hfx : MillerConeBlowUp.fibre (hCH := hCH) x ∈ closure (MillerConeBlowUp.fibre '' s) :=
    image_closure_subset_closure_image hf.continuous ⟨x, hx, rfl⟩
  obtain ⟨t, htsub, htc, hxt⟩ := hct.out _ _ hfx
  let t' : Set D := MillerConeBlowUp.fibre (hCH := hCH) ⁻¹' t
  refine ⟨t', ?_, htc.preimage hf.injective, ?_⟩
  · intro y hy
    obtain ⟨z, hzs, hzy⟩ := htsub hy
    exact hf.injective hzy ▸ hzs
  · rw [hf.isInducing.closure_eq_preimage_closure_image]
    have himg : MillerConeBlowUp.fibre (hCH := hCH) '' t' = t := by
      ext z
      constructor
      · rintro ⟨y, hy, rfl⟩; exact hy
      · intro hzt
        obtain ⟨y, _, rfl⟩ := htsub hzt
        exact ⟨y, hzt, rfl⟩
    rwa [himg]

theorem millerConeBlowUp_not_sequentiallyDiscreteSpace :
    ¬ SequentiallyDiscreteSpace (MillerConeBlowUp hCH D) := by
  intro hsd
  have : Nontrivial MillerBiconnectedSet := MillerBiconnectedSet.nontrivial hCH
  obtain ⟨x, hxne⟩ := exists_ne (MillerConeBlowUp.basePt hCH)
  let x₀ : ({MillerConeBlowUp.basePt hCH}ᶜ : Set MillerBiconnectedSet) := ⟨x, hxne⟩
  have hno_iso :
      ¬ IsOpen ({x₀} : Set ({MillerConeBlowUp.basePt hCH}ᶜ : Set MillerBiconnectedSet)) := by
    intro ho
    have hclop :
        IsClopen ({x₀} : Set ({MillerConeBlowUp.basePt hCH}ᶜ : Set MillerBiconnectedSet)) :=
      ⟨isClosed_singleton, ho⟩
    have : WidelyConnectedSpace MillerBiconnectedSet :=
      MillerBiconnectedSet.widelyConnectedSpace hCH
    have hpc : PreconnectedSpace ({MillerConeBlowUp.basePt hCH}ᶜ : Set MillerBiconnectedSet) :=
      (MillerBiconnectedSet.widelyConnectedSpace_compl_singleton
        (MillerConeBlowUp.basePt hCH)).toPreconnectedSpace
    rcases (preconnectedSpace_iff_clopen.mp hpc) _ hclop with h | h
    · exact (singleton_nonempty x₀).ne_empty h
    · have : Infinite MillerBiconnectedSet := MillerBiconnectedSet.infinite hCH
      have hfin : ({MillerConeBlowUp.basePt hCH, x} : Set MillerBiconnectedSet).Finite :=
        (finite_singleton _).insert _
      obtain ⟨y, hy⟩ := hfin.exists_notMem
      have hyne : y ≠ MillerConeBlowUp.basePt hCH := fun he ↦ hy (Or.inl he)
      have hyx : y ≠ x := fun he ↦ hy (Or.inr he)
      have hmem : (⟨y, hyne⟩ : ({MillerConeBlowUp.basePt hCH}ᶜ : Set MillerBiconnectedSet)) ∈
          ({x₀} : Set _) := h ▸ mem_univ _
      exact hyx (congrArg Subtype.val hmem)
  have hxcl :
      x₀ ∈ closure ({x₀}ᶜ : Set ({MillerConeBlowUp.basePt hCH}ᶜ : Set MillerBiconnectedSet)) := by
    rw [mem_closure_iff]
    intro U hUo hxU
    by_contra! hdisj
    have hUeq : U = {x₀} := subset_antisymm
      (fun y hyU ↦ by_contra fun hne ↦
        (eq_empty_iff_forall_notMem.mp hdisj y ⟨hyU, hne⟩).elim)
      (singleton_subset_iff.mpr hxU)
    exact hno_iso (hUeq ▸ hUo)
  obtain ⟨u, hu, hut⟩ := mem_closure_iff_seq_limit.mp hxcl
  have ht : Tendsto (fun n ↦ MillerConeBlowUp.graph (hCH := hCH) (D := D) (u n)) atTop
      (𝓝 (MillerConeBlowUp.graph (hCH := hCH) (D := D) x₀)) :=
    (MillerConeBlowUp.isOpenEmbedding_graph.continuous.tendsto x₀).comp hut
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hsd.eventually_eq_of_tendsto _ _ ht)
  exact hu N (MillerConeBlowUp.graph_injective (hN N le_rfl))

private theorem exists_notMem_millerSet (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ∃ q : MillerPlane.carrier, q ∉ millerBiconnectedSet := by
  by_contra h
  push Not at h
  have huniv : millerBiconnectedSet = univ := eq_univ_of_forall h
  have hcomp : IsCompact (univ : Set MillerBiconnectedSet) := by
    have : IsCompact (univ : Set MillerPlane.carrier) := isCompact_univ
    have hemb : IsEmbedding (Subtype.val : MillerBiconnectedSet → MillerPlane.carrier) :=
      IsEmbedding.subtypeVal
    rw [hemb.isCompact_iff, image_univ]
    have hr : range (Subtype.val : MillerBiconnectedSet → MillerPlane.carrier) = univ :=
      (Subtype.range_val (s := millerBiconnectedSet)).trans huniv
    rw [hr]
    exact this
  have : CompactSpace MillerBiconnectedSet := ⟨hcomp⟩
  exact MillerBiconnectedSet.not_isCompletelyMetrizableSpace hCH inferInstance

theorem millerConeBlowUp_not_pseudocompactSpace :
    ¬ PseudocompactSpace (MillerConeBlowUp hCH D) := by
  obtain ⟨q, hq⟩ := exists_notMem_millerSet hCH
  let g : MillerConeBlowUp hCH D → ℝ := fun w ↦ (dist ((MillerConeBlowUp.proj w).val) q)⁻¹
  have hne : ∀ w : MillerConeBlowUp hCH D, dist ((MillerConeBlowUp.proj w).val) q ≠ 0 := fun w h ↦
    hq ((dist_eq_zero.mp h) ▸ (MillerConeBlowUp.proj w).property)
  have hg_cont : Continuous g :=
    ((continuous_subtypeVal.comp MillerConeBlowUp.continuous_proj).dist continuous_const).inv₀ hne
  intro hpc
  obtain ⟨M, hM⟩ := (hpc.bddAbove_and_bddBelow_range ⟨g, hg_cont⟩).1
  let ε : ℝ := min ((max M 0 + 1)⁻¹) (dist (MillerConeBlowUp.basePt hCH).val q)
  have hε : 0 < ε :=
    lt_min (by positivity) (dist_pos.mpr fun h ↦ hq (h ▸ (MillerConeBlowUp.basePt hCH).property))
  obtain ⟨x, hxball, hxM⟩ := mem_closure_iff.mp (MillerBiconnectedSet.dense hCH q)
    (Metric.ball q ε) Metric.isOpen_ball (Metric.mem_ball_self hε)
  have hxne : (⟨x, hxM⟩ : MillerBiconnectedSet) ≠ MillerConeBlowUp.basePt hCH := by
    intro heq
    have hlt : dist x q < dist (MillerConeBlowUp.basePt hCH).val q :=
      lt_of_lt_of_le (Metric.mem_ball.mp hxball) (min_le_right _ _)
    rw [show x = (MillerConeBlowUp.basePt hCH).val from congrArg Subtype.val heq] at hlt
    exact lt_irrefl _ hlt
  let w : MillerConeBlowUp hCH D := MillerConeBlowUp.graph ⟨⟨x, hxM⟩, hxne⟩
  have hle : g w ≤ M := hM ⟨w, rfl⟩
  have hdist_pos : 0 < dist x q := dist_pos.mpr fun h ↦ hq (h ▸ hxM)
  have hdist_lt : dist x q < (max M 0 + 1)⁻¹ :=
    lt_of_lt_of_le (Metric.mem_ball.mp hxball) (min_le_left _ _)
  have hgt : max M 0 + 1 < g w := by
    change max M 0 + 1 < (dist x q)⁻¹
    rw [lt_inv_comm₀ (by positivity) hdist_pos]
    exact hdist_lt
  linarith [le_max_left M 0]

theorem millerConeBlowUp_hasCountableDispersionSet [TotallyDisconnectedSpace D] :
    HasCountableDispersionSet (MillerConeBlowUp hCH D) := by
  let S : Set (MillerConeBlowUp hCH D) :=
    MillerConeBlowUp.graph '' {z : ({MillerConeBlowUp.basePt hCH}ᶜ : Set MillerBiconnectedSet) |
      z.val.val ∈ MillerCH.seed}
  refine ⟨S, ?_, ?_⟩
  · have hinj : Function.Injective
        (fun z : ({MillerConeBlowUp.basePt hCH}ᶜ : Set MillerBiconnectedSet) ↦ z.val.val) :=
      fun _ _ h ↦ Subtype.ext (Subtype.ext h)
    exact (MillerCH.seed_countable.preimage hinj).image _
  · intro C hCsub hCconn x hx y hy
    by_contra hne
    have hCnot : ¬ C.Subsingleton := fun hs ↦ hne (hs hx hy)
    by_cases hproj_sub : (MillerConeBlowUp.proj '' C).Subsingleton
    · have hproj_eq : ∀ z ∈ C, z.val.1 = x.val.1 := fun z hz ↦
        hproj_sub ⟨z, hz, rfl⟩ ⟨x, hx, rfl⟩
      by_cases hxbase : x.val.1 = MillerConeBlowUp.basePt hCH
      · have hCfibre : C ⊆ range (MillerConeBlowUp.fibre (hCH := hCH) (D := D)) := fun z hz ↦
          (MillerConeBlowUp.mem_range_fibre_iff z).mpr ((hproj_eq z hz).trans hxbase)
        have hf := MillerConeBlowUp.isClosedEmbedding_fibre (hCH := hCH) (D := D)
        have hpre_conn : IsPreconnected (MillerConeBlowUp.fibre (hCH := hCH) ⁻¹' C) := by
          rw [← hf.isInducing.isPreconnected_image]
          have himg : MillerConeBlowUp.fibre (hCH := hCH) ''
              (MillerConeBlowUp.fibre (hCH := hCH) ⁻¹' C) = C :=
            image_preimage_eq_iff.mpr hCfibre
          rwa [himg]
        obtain ⟨dx, rfl⟩ := hCfibre hx
        obtain ⟨dy, rfl⟩ := hCfibre hy
        have hdeq : dx = dy := hpre_conn.subsingleton (by simpa using hx) (by simpa using hy)
        exact hne (congrArg _ hdeq)
      · obtain ⟨gx, rfl⟩ := (MillerConeBlowUp.mem_range_graph_iff x).mpr hxbase
        obtain ⟨gy, rfl⟩ := (MillerConeBlowUp.mem_range_graph_iff y).mpr
          (by rw [hproj_eq y hy]; exact hxbase)
        have hg : gx = gy := Subtype.ext (hproj_eq _ hy).symm
        exact hne (congrArg _ hg)
    · have hproj_conn : IsPreconnected (MillerConeBlowUp.proj '' C) :=
        hCconn.image _ MillerConeBlowUp.continuous_proj.continuousOn
      have : WidelyConnectedSpace MillerBiconnectedSet :=
        MillerBiconnectedSet.widelyConnectedSpace hCH
      have hBconn : IsPreconnected ({MillerConeBlowUp.basePt hCH}ᶜ : Set MillerBiconnectedSet) :=
        WidelyConnectedSpace.isPreconnected_puncture (MillerConeBlowUp.basePt hCH)
      have hBnot : ¬ ({MillerConeBlowUp.basePt hCH}ᶜ : Set MillerBiconnectedSet).Subsingleton := by
        intro hsub
        have : Infinite MillerBiconnectedSet := MillerBiconnectedSet.infinite hCH
        obtain ⟨a, ha⟩ := (finite_singleton (MillerConeBlowUp.basePt hCH)).exists_notMem
        obtain ⟨b, hb⟩ :=
          ((finite_singleton (MillerConeBlowUp.basePt hCH)).insert a).exists_notMem
        exact hb (Or.inl (hsub (show a ∈ _ from ha) (show b ∈ _ from fun h ↦ hb (Or.inr h))).symm)
      obtain ⟨m, ⟨⟨z, hzC, rfl⟩, hmne⟩, hmseed⟩ :=
        S2MillerRefinements.exists_inter_seed_of_preconnected hCH hproj_conn hproj_sub hBconn hBnot
      obtain ⟨gz, rfl⟩ := (MillerConeBlowUp.mem_range_graph_iff z).mpr hmne
      exact hCsub hzC ⟨gz, hmseed, rfl⟩

theorem millerConeBlowUp_card_le (hD : Cardinal.mk D ≤ 2 ^ Cardinal.continuum) :
    Cardinal.mk (MillerConeBlowUp hCH D) ≤ 2 ^ Cardinal.continuum := by
  let f : MillerConeBlowUp hCH D → MillerBiconnectedSet ⊕ D := fun z ↦
    if h : z.val.1 = MillerConeBlowUp.basePt hCH then
      Sum.inr ((MillerConeBlowUp.mem_range_fibre_iff z).mpr h).choose
    else
      Sum.inl z.val.1
  have hf : Function.Injective f := by
    intro a b hab
    dsimp only [f] at hab
    by_cases ha : a.val.1 = MillerConeBlowUp.basePt hCH
    · by_cases hb : b.val.1 = MillerConeBlowUp.basePt hCH
      · simp only [ha, hb, ↓reduceDIte] at hab
        have ha' := ((MillerConeBlowUp.mem_range_fibre_iff a).mpr ha).choose_spec
        have hb' := ((MillerConeBlowUp.mem_range_fibre_iff b).mpr hb).choose_spec
        rw [← ha', ← hb', Sum.inr.inj hab]
      · simp only [ha, hb, ↓reduceDIte] at hab
        exact absurd hab Sum.inr_ne_inl
    · by_cases hb : b.val.1 = MillerConeBlowUp.basePt hCH
      · simp only [ha, hb, ↓reduceDIte] at hab
        exact absurd hab Sum.inl_ne_inr
      · simp only [ha, hb, ↓reduceDIte] at hab
        obtain ⟨ga, hga⟩ := (MillerConeBlowUp.mem_range_graph_iff a).mpr ha
        obtain ⟨gb, hgb⟩ := (MillerConeBlowUp.mem_range_graph_iff b).mpr hb
        rw [← hga, ← hgb]
        have h1 : ga.val = gb.val := by
          have hga' : a.val.1 = ga.val :=
            congrArg (fun z : MillerConeBlowUp hCH D ↦ z.val.1) hga.symm
          have hgb' : b.val.1 = gb.val :=
            congrArg (fun z : MillerConeBlowUp hCH D ↦ z.val.1) hgb.symm
          exact hga'.symm.trans ((Sum.inl.inj hab).trans hgb')
        exact congrArg MillerConeBlowUp.graph (Subtype.ext h1)
  have hM : Cardinal.mk MillerBiconnectedSet ≤ 2 ^ Cardinal.continuum := by
    have hMc : Cardinal.mk MillerBiconnectedSet ≤ Cardinal.continuum := by
      calc Cardinal.mk MillerBiconnectedSet ≤ Cardinal.mk MillerPlane.carrier :=
            Cardinal.mk_subtype_le _
        _ ≤ Cardinal.mk (ℝ × ℝ) := Cardinal.mk_subtype_le _
        _ = Cardinal.continuum * Cardinal.continuum := by simp only [Cardinal.mk_prod,
            Cardinal.lift_eq_id, Cardinal.mk_real, id_eq, Cardinal.continuum_mul_self]
        _ = Cardinal.continuum := Cardinal.mul_eq_self Cardinal.aleph0_le_continuum
    exact hMc.trans (Cardinal.cantor Cardinal.continuum).le
  have hinf : Cardinal.aleph0 ≤ (2 : Cardinal.{0}) ^ Cardinal.continuum :=
    Cardinal.aleph0_le_continuum.trans (Cardinal.cantor Cardinal.continuum).le
  calc Cardinal.mk (MillerConeBlowUp hCH D) ≤ Cardinal.mk (MillerBiconnectedSet ⊕ D) :=
        Cardinal.mk_le_of_injective hf
    _ = Cardinal.mk MillerBiconnectedSet + Cardinal.mk D := by simp only [Cardinal.mk_sum,
        Cardinal.lift_eq_id, id_eq]
    _ ≤ 2 ^ Cardinal.continuum + 2 ^ Cardinal.continuum := add_le_add hM hD
    _ = 2 ^ Cardinal.continuum := Cardinal.add_eq_self hinf

end MillerConeBlowUpHelpers

namespace MillerPowerBlowUps

local instance : SeparableSpace NaturalsContinuumPower := NaturalsContinuumPower.separableSpace

private theorem not_countablyTightSpace_naturalsContinuumPower :
    ¬ CountablyTightSpace NaturalsContinuumPower := by
  intro hct
  let A : Set NaturalsContinuumPower := {f | {x : unitInterval | f x = 0}.Finite}
  let zeroFn : NaturalsContinuumPower := fun _ ↦ 0
  have hcl : zeroFn ∈ closure A := by
    rw [mem_closure_iff]
    intro U hUo h0U
    rw [isOpen_pi_iff] at hUo
    obtain ⟨I, u, hu, hIU⟩ := hUo zeroFn h0U
    classical
    let g : NaturalsContinuumPower := fun x ↦ if x ∈ I then 0 else 1
    refine ⟨g, hIU fun x hx ↦ ?_, ?_⟩
    · have hxI : x ∈ I := Finset.mem_coe.mp hx
      have hx' : g x = zeroFn x := by simp only [hxI, ↓reduceIte, g, zeroFn]
      rw [hx']
      exact (hu x hxI).2
    · change {x : unitInterval | g x = 0}.Finite
      refine I.finite_toSet.subset fun x hx ↦ ?_
      by_contra hxI
      simp only [ite_eq_left_iff, one_ne_zero, imp_false, Decidable.not_not,
          SetLike.setOfPred_mem_eq, hxI, g] at hx
  obtain ⟨C, hCA, hCc, h0C⟩ := hct.out A zeroFn hcl
  let S : Set unitInterval := ⋃ f ∈ C, {x : unitInterval | f x = 0}
  have hSc : S.Countable := hCc.biUnion fun f hf ↦ (hCA hf).countable
  have hI_unc : ¬ (univ : Set unitInterval).Countable := by
    intro hc
    have hle : Cardinal.mk unitInterval ≤ Cardinal.aleph0 := by
      simpa only [Cardinal.mk_unitInterval,
          Cardinal.mk_univ] using Cardinal.le_aleph0_iff_set_countable.mpr hc
    have hcard : Cardinal.mk unitInterval = Cardinal.continuum :=
      Cardinal.mk_Icc_real zero_lt_one
    rw [hcard] at hle
    exact Cardinal.aleph0_lt_continuum.not_ge hle
  have hex : (univ \ S).Nonempty := by
    by_contra h
    rw [Set.not_nonempty_iff_eq_empty, sdiff_eq_empty] at h
    exact hI_unc (hSc.mono h)
  obtain ⟨x₀, _, hx₀S⟩ := hex
  have hUo : IsOpen ((fun f : NaturalsContinuumPower ↦ f x₀) ⁻¹' {0}) :=
    (isOpen_discrete ({0} : Set ℕ)).preimage (continuous_apply x₀)
  obtain ⟨f, hf0, hfC⟩ := mem_closure_iff.mp h0C _ hUo rfl
  exact hx₀S (mem_biUnion hfC hf0)

private theorem not_countablyTightSpace_sum_inl {Y : Type*} [TopologicalSpace Y] :
    ¬ CountablyTightSpace (NaturalsContinuumPower ⊕ Y) := by
  intro hct
  apply not_countablyTightSpace_naturalsContinuumPower
  refine ⟨fun s x hx ↦ ?_⟩
  have hfx : (Sum.inl x : NaturalsContinuumPower ⊕ Y) ∈ closure (Sum.inl '' s) :=
    image_closure_subset_closure_image continuous_inl ⟨x, hx, rfl⟩
  obtain ⟨t, htsub, htc, hxt⟩ := hct.out _ _ hfx
  refine ⟨Sum.inl ⁻¹' t, fun y hy ↦ ?_, htc.preimage Sum.inl_injective, ?_⟩
  · obtain ⟨z, hzs, hzy⟩ := htsub hy
    exact Sum.inl.inj hzy ▸ hzs
  · have hind := (IsClosedEmbedding.inl (X := NaturalsContinuumPower) (Y := Y)).isInducing
    rw [hind.closure_eq_preimage_closure_image]
    have himg : (Sum.inl : NaturalsContinuumPower → NaturalsContinuumPower ⊕ Y) ''
        (Sum.inl ⁻¹' t) = t := by
      ext z
      constructor
      · rintro ⟨y, hy, rfl⟩; exact hy
      · intro hzt
        obtain ⟨y, _, rfl⟩ := htsub hzt
        exact ⟨y, hzt, rfl⟩
    rwa [himg]

private theorem card_naturalsContinuumPower :
    Cardinal.mk NaturalsContinuumPower = 2 ^ Cardinal.continuum := by
  change Cardinal.mk (unitInterval → ℕ) = 2 ^ Cardinal.continuum
  rw [Cardinal.mk_arrow, Cardinal.mk_nat, Cardinal.mk_Icc_real zero_lt_one]
  simp only [Cardinal.lift_id]
  apply le_antisymm
  · calc (Cardinal.aleph0 : Cardinal.{0}) ^ Cardinal.continuum ≤
          (2 ^ Cardinal.aleph0) ^ Cardinal.continuum :=
        Cardinal.power_le_power_right (Cardinal.cantor Cardinal.aleph0).le
      _ = 2 ^ (Cardinal.aleph0 * Cardinal.continuum) := by rw [← Cardinal.power_mul]
      _ = 2 ^ Cardinal.continuum := by
        rw [Cardinal.mul_eq_right Cardinal.aleph0_le_continuum Cardinal.aleph0_le_continuum
          Cardinal.aleph0_ne_zero]
  · exact Cardinal.power_le_power_right Cardinal.natCast_le_aleph0

private theorem not_card_c_of_naturalsPower {hch : Cardinal.continuum.{0} = Cardinal.aleph 1}
    {Y : Type} [TopologicalSpace Y] [SeparableSpace Y] :
    ¬ (Cardinal.mk (MillerConeBlowUp hch (NaturalsContinuumPower ⊕ Y)) = Cardinal.continuum) := by
  intro heq
  have hle :
      2 ^ Cardinal.continuum ≤
        Cardinal.mk (MillerConeBlowUp hch (NaturalsContinuumPower ⊕ Y)) := by
    rw [← card_naturalsContinuumPower]
    exact Cardinal.mk_le_of_injective
      ((MillerConeBlowUp.fibre_injective (hCH := hch) (D := NaturalsContinuumPower ⊕ Y)).comp
        Sum.inl_injective)
  rw [heq] at hle
  exact (Cardinal.cantor Cardinal.continuum).not_ge hle

private theorem card_sum_le_two_to_c {Y : Type} (hY : Cardinal.mk Y ≤ 2 ^ Cardinal.continuum) :
    Cardinal.mk (NaturalsContinuumPower ⊕ Y) ≤ 2 ^ Cardinal.continuum := by
  have hinf : Cardinal.aleph0 ≤ (2 : Cardinal.{0}) ^ Cardinal.continuum :=
    Cardinal.aleph0_le_continuum.trans (Cardinal.cantor Cardinal.continuum).le
  calc Cardinal.mk (NaturalsContinuumPower ⊕ Y) =
        Cardinal.mk NaturalsContinuumPower + Cardinal.mk Y := by simp only [Cardinal.mk_sum,
            Cardinal.lift_eq_id, Cardinal.mk_pi, Cardinal.mk_eq_aleph0, Cardinal.prod_const, id_eq,
            Cardinal.mk_unitInterval]
    _ ≤ 2 ^ Cardinal.continuum + 2 ^ Cardinal.continuum := by
        rw [card_naturalsContinuumPower]; exact add_le_add le_rfl hY
    _ = 2 ^ Cardinal.continuum := Cardinal.add_eq_self hinf

variable (hch : Cardinal.continuum.{0} = Cardinal.aleph 1)

-- 7a. `MillerPowerSorgenfreyBlowUp`
theorem sorgenfrey_card_le :
    Cardinal.mk (MillerPowerSorgenfreyBlowUp hch) ≤ 2 ^ Cardinal.continuum := by
  let _ : SeparableSpace NaturalsContinuumPower := NaturalsContinuumPower.separableSpace
  refine millerConeBlowUp_card_le (card_sum_le_two_to_c ?_)
  have hS : Cardinal.mk (SorgenfreyLine × SorgenfreyLine) = Cardinal.continuum := by
    change Cardinal.mk (ℝ × ℝ) = Cardinal.continuum
    simp only [Cardinal.mk_prod, Cardinal.lift_eq_id, Cardinal.mk_real, id_eq,
        Cardinal.mul_eq_self Cardinal.aleph0_le_continuum]
  rw [hS]
  exact (Cardinal.cantor Cardinal.continuum).le

theorem sorgenfrey_not_card_c :
    ¬ (Cardinal.mk (MillerPowerSorgenfreyBlowUp hch) = Cardinal.continuum) :=
  not_card_c_of_naturalsPower (Y := SorgenfreyLine × SorgenfreyLine)

theorem sorgenfrey_separableSpace : SeparableSpace (MillerPowerSorgenfreyBlowUp hch) := by
  let _ : SeparableSpace NaturalsContinuumPower := NaturalsContinuumPower.separableSpace
  exact millerConeBlowUp_separableSpace

theorem sorgenfrey_not_countablyTightSpace :
    ¬ CountablyTightSpace (MillerPowerSorgenfreyBlowUp hch) := by
  let _ : SeparableSpace NaturalsContinuumPower := NaturalsContinuumPower.separableSpace
  exact millerConeBlowUp_not_countablyTightSpace not_countablyTightSpace_sum_inl

theorem sorgenfrey_not_sequentiallyDiscreteSpace :
    ¬ SequentiallyDiscreteSpace (MillerPowerSorgenfreyBlowUp hch) := by
  let _ : SeparableSpace NaturalsContinuumPower := NaturalsContinuumPower.separableSpace
  exact millerConeBlowUp_not_sequentiallyDiscreteSpace

theorem sorgenfrey_not_pseudocompactSpace :
    ¬ PseudocompactSpace (MillerPowerSorgenfreyBlowUp hch) := by
  let _ : SeparableSpace NaturalsContinuumPower := NaturalsContinuumPower.separableSpace
  exact millerConeBlowUp_not_pseudocompactSpace

theorem sorgenfrey_hasCountableDispersionSet :
    HasCountableDispersionSet (MillerPowerSorgenfreyBlowUp hch) := by
  let _ : SeparableSpace NaturalsContinuumPower := NaturalsContinuumPower.separableSpace
  let _ : TotallyDisconnectedSpace (NaturalsContinuumPower ⊕ (SorgenfreyLine × SorgenfreyLine)) :=
    totallyDisconnectedSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  exact millerConeBlowUp_hasCountableDispersionSet

-- 7b. `MillerPowerDeletedCorkscrewBlowUp`
private theorem card_sorgenfreyCorkscrew_le :
    Cardinal.mk (SorgenfreyCorkscrew hch) ≤ Cardinal.continuum := by
  let f : SorgenfreyCorkscrew hch → Option (Option (ℤ × (SorgenfreyLine × SorgenfreyLine)))
    | .neg => none
    | .pos => some none
    | .point k y => some (some (k, y))
  have hf : Function.Injective f := by
    rintro (_ | _ | ⟨k1, y1⟩) (_ | _ | ⟨k2, y2⟩) h
    · rfl
    · cases h
    · cases h
    · cases h
    · rfl
    · cases h
    · cases h
    · cases h
    · cases h; rfl
  have h1c : (1 : Cardinal.{0}) ≤ Cardinal.continuum :=
    Cardinal.one_le_aleph0.trans Cardinal.aleph0_le_continuum
  have hS : Cardinal.mk (SorgenfreyLine × SorgenfreyLine) = Cardinal.continuum := by
    change Cardinal.mk (ℝ × ℝ) = Cardinal.continuum
    simp only [Cardinal.mk_prod, Cardinal.lift_eq_id, Cardinal.mk_real, id_eq,
        Cardinal.mul_eq_self Cardinal.aleph0_le_continuum]
  calc Cardinal.mk (SorgenfreyCorkscrew hch) ≤
        Cardinal.mk (Option (Option (ℤ × (SorgenfreyLine × SorgenfreyLine)))) :=
      Cardinal.mk_le_of_injective hf
    _ = 1 + (1 + Cardinal.aleph0 * Cardinal.mk (SorgenfreyLine × SorgenfreyLine)) := by
        simp only [Cardinal.mk_option, Cardinal.mk_prod, Cardinal.lift_eq_id,
            Cardinal.mk_eq_aleph0, id_eq, Cardinal.mul_mk_eq_max, max_self, Cardinal.aleph0_le_mk,
            Cardinal.aleph0_mul_eq, Cardinal.add_one_of_aleph0_le, add_comm]
    _ = 1 + (1 + Cardinal.aleph0 * Cardinal.continuum) := by rw [hS]
    _ = 1 + (1 + Cardinal.continuum) := by
        rw [Cardinal.mul_eq_right Cardinal.aleph0_le_continuum Cardinal.aleph0_le_continuum
          Cardinal.aleph0_ne_zero]
    _ = Cardinal.continuum := by
        rw [Cardinal.add_eq_right Cardinal.aleph0_le_continuum h1c,
          Cardinal.add_eq_right Cardinal.aleph0_le_continuum h1c]

theorem deletedCorkscrew_card_le :
    Cardinal.mk (MillerPowerDeletedCorkscrewBlowUp hch) ≤ 2 ^ Cardinal.continuum := by
  let _ : SeparableSpace NaturalsContinuumPower := NaturalsContinuumPower.separableSpace
  refine millerConeBlowUp_card_le (card_sum_le_two_to_c ?_)
  exact ((Cardinal.mk_subtype_le _).trans (card_sorgenfreyCorkscrew_le hch)).trans
    (Cardinal.cantor Cardinal.continuum).le

theorem deletedCorkscrew_not_card_c :
    ¬ (Cardinal.mk (MillerPowerDeletedCorkscrewBlowUp hch) = Cardinal.continuum) :=
  not_card_c_of_naturalsPower (Y := DeletedSorgenfreyCorkscrew hch)

theorem deletedCorkscrew_separableSpace :
    SeparableSpace (MillerPowerDeletedCorkscrewBlowUp hch) := by
  let _ : SeparableSpace NaturalsContinuumPower := NaturalsContinuumPower.separableSpace
  exact millerConeBlowUp_separableSpace

theorem deletedCorkscrew_not_countablyTightSpace :
    ¬ CountablyTightSpace (MillerPowerDeletedCorkscrewBlowUp hch) := by
  let _ : SeparableSpace NaturalsContinuumPower := NaturalsContinuumPower.separableSpace
  exact millerConeBlowUp_not_countablyTightSpace not_countablyTightSpace_sum_inl

theorem deletedCorkscrew_not_sequentiallyDiscreteSpace :
    ¬ SequentiallyDiscreteSpace (MillerPowerDeletedCorkscrewBlowUp hch) := by
  let _ : SeparableSpace NaturalsContinuumPower := NaturalsContinuumPower.separableSpace
  exact millerConeBlowUp_not_sequentiallyDiscreteSpace

theorem deletedCorkscrew_not_pseudocompactSpace :
    ¬ PseudocompactSpace (MillerPowerDeletedCorkscrewBlowUp hch) := by
  let _ : SeparableSpace NaturalsContinuumPower := NaturalsContinuumPower.separableSpace
  exact millerConeBlowUp_not_pseudocompactSpace

theorem deletedCorkscrew_hasCountableDispersionSet :
    HasCountableDispersionSet (MillerPowerDeletedCorkscrewBlowUp hch) := by
  let _ : SeparableSpace NaturalsContinuumPower := NaturalsContinuumPower.separableSpace
  let _ : TotallyDisconnectedSpace (NaturalsContinuumPower ⊕ DeletedSorgenfreyCorkscrew hch) :=
    totallyDisconnectedSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  exact millerConeBlowUp_hasCountableDispersionSet

-- 7c. `MillerPowerCorkscrewBlowUp`
theorem corkscrew_card_le :
    Cardinal.mk (MillerPowerCorkscrewBlowUp hch) ≤ 2 ^ Cardinal.continuum := by
  let _ : SeparableSpace NaturalsContinuumPower := NaturalsContinuumPower.separableSpace
  refine millerConeBlowUp_card_le (card_sum_le_two_to_c ?_)
  exact (card_sorgenfreyCorkscrew_le hch).trans (Cardinal.cantor Cardinal.continuum).le

theorem corkscrew_not_card_c :
    ¬ (Cardinal.mk (MillerPowerCorkscrewBlowUp hch) = Cardinal.continuum) :=
  not_card_c_of_naturalsPower (Y := SorgenfreyCorkscrew hch)

theorem corkscrew_separableSpace : SeparableSpace (MillerPowerCorkscrewBlowUp hch) := by
  let _ : SeparableSpace NaturalsContinuumPower := NaturalsContinuumPower.separableSpace
  exact millerConeBlowUp_separableSpace

theorem corkscrew_not_countablyTightSpace :
    ¬ CountablyTightSpace (MillerPowerCorkscrewBlowUp hch) := by
  let _ : SeparableSpace NaturalsContinuumPower := NaturalsContinuumPower.separableSpace
  exact millerConeBlowUp_not_countablyTightSpace not_countablyTightSpace_sum_inl

theorem corkscrew_not_sequentiallyDiscreteSpace :
    ¬ SequentiallyDiscreteSpace (MillerPowerCorkscrewBlowUp hch) := by
  let _ : SeparableSpace NaturalsContinuumPower := NaturalsContinuumPower.separableSpace
  exact millerConeBlowUp_not_sequentiallyDiscreteSpace

theorem corkscrew_not_pseudocompactSpace :
    ¬ PseudocompactSpace (MillerPowerCorkscrewBlowUp hch) := by
  let _ : SeparableSpace NaturalsContinuumPower := NaturalsContinuumPower.separableSpace
  exact millerConeBlowUp_not_pseudocompactSpace

theorem corkscrew_hasCountableDispersionSet :
    HasCountableDispersionSet (MillerPowerCorkscrewBlowUp hch) := by
  let _ : SeparableSpace NaturalsContinuumPower := NaturalsContinuumPower.separableSpace
  let _ : TotallyDisconnectedSpace (NaturalsContinuumPower ⊕ SorgenfreyCorkscrew hch) :=
    totallyDisconnectedSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  exact millerConeBlowUp_hasCountableDispersionSet

end MillerPowerBlowUps

/-! ### 8. General quotient helpers & `CHScatteredQuotients` -/

section QuotientHelpers

theorem sequentialSpace_of_coinduced {X Y : Type*} [TopologicalSpace X] [SequentialSpace X]
    {f : X → Y} :
    @SequentialSpace Y (TopologicalSpace.coinduced f inferInstance) := by
  let _ : TopologicalSpace Y := TopologicalSpace.coinduced f inferInstance
  refine ⟨fun s hs ↦ ?_⟩
  have hpre : IsSeqClosed (f ⁻¹' s) := by
    intro u x hu hux
    have hcont : Continuous f := continuous_coinduced_rng
    exact hs (fun n ↦ hu n) ((hcont.tendsto x).comp hux)
  have hcl : IsClosed (f ⁻¹' s) := hpre.isClosed
  rwa [← isOpen_compl_iff, isOpen_coinduced, preimage_compl, isOpen_compl_iff]

theorem not_sequentiallyDiscreteSpace_of_sequential_not_discrete {X : Type*} [TopologicalSpace X]
    [SequentialSpace X] (hnd : ¬ DiscreteTopology X) : ¬ SequentiallyDiscreteSpace X := by
  intro hsd
  apply hnd
  rw [discreteTopology_iff_forall_isClosed]
  intro s
  apply IsSeqClosed.isClosed
  intro u x hu hux
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hsd.eventually_eq_of_tendsto u x hux)
  exact (hN N le_rfl) ▸ hu N

theorem separableSpace_of_surjective {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [SeparableSpace X] {f : X → Y} (hfc : Continuous f) (hfs : Function.Surjective f) :
    SeparableSpace Y := by
  obtain ⟨D, hDc, hDd⟩ := TopologicalSpace.exists_countable_dense X
  refine ⟨⟨f '' D, hDc.image f, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨y, hyU⟩
  obtain ⟨x, rfl⟩ := hfs y
  obtain ⟨z, hzU, hzD⟩ := hDd.inter_open_nonempty (f ⁻¹' U) (hUo.preimage hfc) ⟨x, hyU⟩
  exact ⟨f z, hzU, z, hzD, rfl⟩

end QuotientHelpers

namespace CHScatteredClosures

open TopologyByExample.CHScattered
open TopologyByExample.Conj3ScatteredNormalZD

variable (h : Cardinal.continuum.{0} = Cardinal.aleph 1)

private theorem firstCountable_base : FirstCountableTopology (CHScattered.Space h) :=
  ⟨fun p ↦ (CHScattered.nhds_hasBasis_nhdSet (CHScattered.data h) p).isCountablyGenerated⟩

private theorem separable_base : SeparableSpace (CHScattered.Space h) := by
  let Q : Set (ℝ × ℝ) := range (fun q : ℚ × ℚ ↦ ((q.1 : ℝ), (q.2 : ℝ)))
  have hQc : Q.Countable := countable_range _
  have hQd : Dense Q := by
    have h1 : Dense (range ((↑) : ℚ → ℝ)) := Rat.denseRange_cast
    have heq : Q = range ((↑) : ℚ → ℝ) ×ˢ range ((↑) : ℚ → ℝ) := by
      ext ⟨a, b⟩
      simp only [Q, mem_range, mem_prod, Prod.exists, Prod.mk.injEq]
      exact ⟨fun ⟨q1, q2, h1, h2⟩ ↦ ⟨⟨q1, h1⟩, ⟨q2, h2⟩⟩,
        fun ⟨⟨q1, h1⟩, ⟨q2, h2⟩⟩ ↦ ⟨q1, q2, h1, h2⟩⟩
    rw [heq]
    exact h1.prod h1
  let C₀ : Set (CHScattered.Space h) := CHScattered.toPlane h ⁻¹' Q
  have hC₀c : C₀.Countable := hQc.preimage (CHScattered.toPlane_bijective h).injective
  let F : Set (CHScattered.Space h) := closure C₀
  have hQsub : Q ⊆ CHScattered.toPlane h '' F := by
    intro q hq
    obtain ⟨x, hx⟩ := (CHScattered.toPlane_bijective h).surjective q
    refine ⟨x, subset_closure ?_, hx⟩
    change CHScattered.toPlane h x ∈ Q
    rwa [hx]
  have hcl_univ : closure (CHScattered.toPlane h '' F) = univ :=
    subset_antisymm (subset_univ _) (hQd.closure_eq ▸ closure_mono hQsub)
  have hdiff_c : (univ \ CHScattered.toPlane h '' F).Countable := by
    rw [← hcl_univ]
    exact CHScattered.countable_closure_sdiff_image h isClosed_closure
  have hFc : Fᶜ.Countable := by
    have heq : Fᶜ = CHScattered.toPlane h ⁻¹' (univ \ CHScattered.toPlane h '' F) := by
      ext x
      simp only [mem_compl_iff, mem_preimage, Set.mem_sdiff, mem_univ, true_and, mem_image]
      constructor
      · rintro hx ⟨y, hyF, hyx⟩
        exact hx ((CHScattered.toPlane_bijective h).injective hyx ▸ hyF)
      · intro hx hxF
        exact hx ⟨x, hxF, rfl⟩
    rw [heq]
    exact hdiff_c.preimage (CHScattered.toPlane_bijective h).injective
  refine ⟨⟨C₀ ∪ Fᶜ, hC₀c.union hFc, ?_⟩⟩
  rw [dense_iff_closure_eq, closure_union]
  apply eq_univ_of_forall
  intro x
  by_cases hx : x ∈ F
  · exact Or.inl hx
  · exact Or.inr (subset_closure hx)

private theorem card_single : Cardinal.mk (CHScattered.Single h) = Cardinal.continuum := by
  apply le_antisymm
  · have hsurj := collapseOneMap_surjective (CHScattered.nonempty_line h 0)
    have hbase : Cardinal.mk (CHScattered.Space h) = Cardinal.continuum := by
      have he : CHScattered.Space h ≃ ℝ × ℝ := CHScattered.planeEquiv h
      rw [Cardinal.mk_congr he]
      simp only [Cardinal.mk_prod, Cardinal.lift_eq_id, Cardinal.mk_real, id_eq,
          Cardinal.mul_eq_self Cardinal.aleph0_le_continuum]
    rw [← hbase]
    exact Cardinal.mk_le_of_surjective hsurj
  · let f : ℝ → CHScattered.Single h := fun y ↦
      collapseOneMap (CHScattered.line h 0) ((CHScattered.planeEquiv h).symm (1, y))
    have hf : Function.Injective f := by
      intro y1 y2 hy
      have h1 : (CHScattered.planeEquiv h).symm (1, y1) ∉ CHScattered.line h 0 := by
        change (CHScattered.planeEquiv h ((CHScattered.planeEquiv h).symm (1, y1))).1 ≠ 0
        simp only [Equiv.apply_symm_apply, ne_eq, one_ne_zero, not_false_eq_true]
      have h2 : (CHScattered.planeEquiv h).symm (1, y2) ∉ CHScattered.line h 0 := by
        change (CHScattered.planeEquiv h ((CHScattered.planeEquiv h).symm (1, y2))).1 ≠ 0
        simp only [Equiv.apply_symm_apply, ne_eq, one_ne_zero, not_false_eq_true]
      have he1 : f y1 = .of ⟨_, h1⟩ := collapseOneMap_eq_of_iff.mpr rfl
      have he2 : f y2 = .of ⟨_, h2⟩ := collapseOneMap_eq_of_iff.mpr rfl
      rw [he1, he2] at hy
      have hval := congrArg (fun z : Subtype _ ↦ (CHScattered.planeEquiv h z.val).2)
        (CollapseOne.of.inj hy)
      simpa only [Equiv.apply_symm_apply] using hval
    rw [← Cardinal.mk_real]
    exact Cardinal.mk_le_of_injective hf

private theorem card_double : Cardinal.mk (CHScattered.Double h) = Cardinal.continuum := by
  apply le_antisymm
  · have hsurj := collapseTwoMap_surjective (CHScattered.disjoint_lines h)
      (CHScattered.nonempty_line h 0) (CHScattered.nonempty_line h 1)
    have hbase : Cardinal.mk (CHScattered.Space h) = Cardinal.continuum := by
      have he : CHScattered.Space h ≃ ℝ × ℝ := CHScattered.planeEquiv h
      rw [Cardinal.mk_congr he]
      simp only [Cardinal.mk_prod, Cardinal.lift_eq_id, Cardinal.mk_real, id_eq,
          Cardinal.mul_eq_self Cardinal.aleph0_le_continuum]
    rw [← hbase]
    exact Cardinal.mk_le_of_surjective hsurj
  · let f : ℝ → CHScattered.Double h := fun y ↦
      collapseTwoMap (CHScattered.line h 0) (CHScattered.line h 1)
        ((CHScattered.planeEquiv h).symm (2, y))
    have hf : Function.Injective f := by
      intro y1 y2 hy
      have h10 : (CHScattered.planeEquiv h).symm (2, y1) ∉ CHScattered.line h 0 := by
        change (CHScattered.planeEquiv h ((CHScattered.planeEquiv h).symm (2, y1))).1 ≠ 0
        simp only [Equiv.apply_symm_apply, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true]
      have h11 : (CHScattered.planeEquiv h).symm (2, y1) ∉ CHScattered.line h 1 := by
        change (CHScattered.planeEquiv h ((CHScattered.planeEquiv h).symm (2, y1))).1 ≠ 1
        simp only [Equiv.apply_symm_apply, ne_eq, OfNat.ofNat_ne_one, not_false_eq_true]
      have h20 : (CHScattered.planeEquiv h).symm (2, y2) ∉ CHScattered.line h 0 := by
        change (CHScattered.planeEquiv h ((CHScattered.planeEquiv h).symm (2, y2))).1 ≠ 0
        simp only [Equiv.apply_symm_apply, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true]
      have h21 : (CHScattered.planeEquiv h).symm (2, y2) ∉ CHScattered.line h 1 := by
        change (CHScattered.planeEquiv h ((CHScattered.planeEquiv h).symm (2, y2))).1 ≠ 1
        simp only [Equiv.apply_symm_apply, ne_eq, OfNat.ofNat_ne_one, not_false_eq_true]
      have he1 : f y1 = .of ⟨_, h10, h11⟩ := collapseTwoMap_eq_of_iff.mpr rfl
      have he2 : f y2 = .of ⟨_, h20, h21⟩ := collapseTwoMap_eq_of_iff.mpr rfl
      rw [he1, he2] at hy
      have hval := congrArg (fun z : Subtype _ ↦ (CHScattered.planeEquiv h z.val).2)
        (CollapseTwo.of.inj hy)
      simpa only [Equiv.apply_symm_apply] using hval
    rw [← Cardinal.mk_real]
    exact Cardinal.mk_le_of_injective hf

theorem single_card : Cardinal.mk (CHScattered.Single h) = Cardinal.continuum := card_single h
theorem double_card : Cardinal.mk (CHScattered.Double h) = Cardinal.continuum := card_double h

theorem single_separableSpace : SeparableSpace (CHScattered.Single h) := by
  have : SeparableSpace (CHScattered.Space h) := separable_base h
  exact separableSpace_of_surjective (continuous_collapseOneMap _)
    (collapseOneMap_surjective (CHScattered.nonempty_line h 0))

theorem double_separableSpace : SeparableSpace (CHScattered.Double h) := by
  have : SeparableSpace (CHScattered.Space h) := separable_base h
  exact separableSpace_of_surjective (continuous_collapseTwoMap _ _)
    (collapseTwoMap_surjective (CHScattered.disjoint_lines h)
      (CHScattered.nonempty_line h 0) (CHScattered.nonempty_line h 1))

theorem single_sequentialSpace : SequentialSpace (CHScattered.Single h) := by
  have : FirstCountableTopology (CHScattered.Space h) := firstCountable_base h
  exact sequentialSpace_of_coinduced (f := collapseOneMap (CHScattered.line h 0))

theorem double_sequentialSpace : SequentialSpace (CHScattered.Double h) := by
  have : FirstCountableTopology (CHScattered.Space h) := firstCountable_base h
  exact sequentialSpace_of_coinduced
    (f := collapseTwoMap (CHScattered.line h 0) (CHScattered.line h 1))

theorem single_not_sequentiallyDiscreteSpace :
    ¬ SequentiallyDiscreteSpace (CHScattered.Single h) := by
  have : SequentialSpace (CHScattered.Single h) := single_sequentialSpace h
  exact not_sequentiallyDiscreteSpace_of_sequential_not_discrete fun _ ↦
    CHScattered.Single.not_zeroDimensionalSpace h inferInstance

theorem double_not_sequentiallyDiscreteSpace :
    ¬ SequentiallyDiscreteSpace (CHScattered.Double h) := by
  have : SequentialSpace (CHScattered.Double h) := double_sequentialSpace h
  exact not_sequentiallyDiscreteSpace_of_sequential_not_discrete fun _ ↦
    CHScattered.Double.not_totallySeparatedSpace h inferInstance

theorem single_not_pseudocompactSpace : ¬ PseudocompactSpace (CHScattered.Single h) := by
  intro hpc
  let f : CHScattered.Single h → ℝ
    | .pt => 0
    | .of x => (CHScattered.toPlane h x.val).1
  have hcomp : f ∘ collapseOneMap (CHScattered.line h 0) =
      fun p ↦ (CHScattered.toPlane h p).1 := by
    funext p
    dsimp only [Function.comp]
    by_cases hp : p ∈ CHScattered.line h 0
    · rw [collapseOneMap_eq_pt_iff.mpr hp]; exact hp.symm
    · have hof : collapseOneMap (CHScattered.line h 0) p = .of ⟨p, hp⟩ :=
        collapseOneMap_eq_of_iff.mpr rfl
      rw [hof]
  have hfc : Continuous f := by
    rw [continuous_def]
    intro U hUo
    rw [isOpen_collapseOne_iff, ← preimage_comp, hcomp]
    exact hUo.preimage (continuous_fst.comp (CHScattered.continuous_toPlane h))
  obtain ⟨⟨M, hM⟩, _⟩ := hpc.bddAbove_and_bddBelow_range ⟨f, hfc⟩
  obtain ⟨n, hn⟩ := exists_nat_gt (max M 1)
  let p : CHScattered.Space h := (CHScattered.planeEquiv h).symm ((n : ℝ), 0)
  have hle : (n : ℝ) ≤ M := by
    have hmem : f (collapseOneMap (CHScattered.line h 0) p) ∈ range f := ⟨_, rfl⟩
    have hval : f (collapseOneMap (CHScattered.line h 0) p) = (n : ℝ) := by
      have h1 : f (collapseOneMap (CHScattered.line h 0) p) = (CHScattered.toPlane h p).1 :=
        congrFun hcomp p
      have h2 : CHScattered.toPlane h p = ((n : ℝ), 0) :=
        (CHScattered.planeEquiv h).apply_symm_apply _
      rw [h1, h2]
    rw [hval] at hmem
    exact hM hmem
  linarith [le_max_left M 1]

theorem double_not_pseudocompactSpace : ¬ PseudocompactSpace (CHScattered.Double h) := by
  intro hpc
  let f : CHScattered.Double h → ℝ
    | .ptA => 0
    | .ptB => 1
    | .of x => (CHScattered.toPlane h x.val).1
  have hcomp : f ∘ collapseTwoMap (CHScattered.line h 0) (CHScattered.line h 1) =
      fun p ↦ (CHScattered.toPlane h p).1 := by
    funext p
    dsimp only [Function.comp]
    by_cases hp0 : p ∈ CHScattered.line h 0
    · rw [collapseTwoMap_eq_ptA_iff.mpr hp0]; exact hp0.symm
    · by_cases hp1 : p ∈ CHScattered.line h 1
      · rw [(collapseTwoMap_eq_ptB_iff (CHScattered.disjoint_lines h)).mpr hp1]; exact hp1.symm
      · have hof : collapseTwoMap (CHScattered.line h 0) (CHScattered.line h 1) p =
            .of ⟨p, hp0, hp1⟩ := collapseTwoMap_eq_of_iff.mpr rfl
        rw [hof]
  have hfc : Continuous f := by
    rw [continuous_def]
    intro U hUo
    rw [isOpen_collapseTwo_iff, ← preimage_comp, hcomp]
    exact hUo.preimage (continuous_fst.comp (CHScattered.continuous_toPlane h))
  obtain ⟨⟨M, hM⟩, _⟩ := hpc.bddAbove_and_bddBelow_range ⟨f, hfc⟩
  obtain ⟨n, hn⟩ := exists_nat_gt (max M 2)
  let p : CHScattered.Space h := (CHScattered.planeEquiv h).symm ((n : ℝ), 0)
  have hle : (n : ℝ) ≤ M := by
    have hmem : f (collapseTwoMap (CHScattered.line h 0) (CHScattered.line h 1) p) ∈ range f :=
      ⟨_, rfl⟩
    have hval : f (collapseTwoMap (CHScattered.line h 0) (CHScattered.line h 1) p) = (n : ℝ) := by
      have h1 : f (collapseTwoMap (CHScattered.line h 0) (CHScattered.line h 1) p) =
          (CHScattered.toPlane h p).1 := congrFun hcomp p
      have h2 : CHScattered.toPlane h p = ((n : ℝ), 0) :=
        (CHScattered.planeEquiv h).apply_symm_apply _
      rw [h1, h2]
    rw [hval] at hmem
    exact hM hmem
  linarith [le_max_left M 2]

private theorem exists_off_lines_large_snd (V : Set (CHScattered.Space h))
    (hVo : IsOpen V) (hsub : CHScattered.line h 0 ⊆ V) (n : ℕ) :
    ∃ p ∈ V, p ∉ CHScattered.line h 0 ∧ p ∉ CHScattered.line h 1 ∧
      (n : ℝ) < (CHScattered.toPlane h p).2 := by
  by_contra! hall
  let F : Set (CHScattered.Space h) :=
    Vᶜ ∪ (CHScattered.toPlane h ⁻¹' {q : ℝ × ℝ | q.2 ≤ (n : ℝ)}) ∪ CHScattered.line h 1
  have hFc : IsClosed F :=
    (hVo.isClosed_compl.union (isClosed_Iic.preimage
      (continuous_snd.comp (CHScattered.continuous_toPlane h)))).union
      (CHScattered.isClosed_line h 1)
  have hmiss : ∀ y : ℝ, (n : ℝ) < y → ((0 : ℝ), y) ∉ CHScattered.toPlane h '' F := by
    rintro y hy ⟨p, hpF, hpy⟩
    have hp0 : p ∈ CHScattered.line h 0 := by change (CHScattered.toPlane h p).1 = 0; rw [hpy]
    have hpy2 : (CHScattered.toPlane h p).2 = y := by rw [hpy]
    rcases hpF with (hpVc | hple) | hp1
    · exact hpVc (hsub hp0)
    · change (CHScattered.toPlane h p).2 ≤ (n : ℝ) at hple; linarith
    · exact Set.disjoint_left.mp (CHScattered.disjoint_lines h) hp0 hp1
  have hcl : ∀ y : ℝ, (n : ℝ) < y → ((0 : ℝ), y) ∈ closure (CHScattered.toPlane h '' F) := by
    intro y hy
    rw [Metric.mem_closure_iff]
    intro ε hε
    let x' : ℝ := min (ε / 2) (1 / 2)
    have hx'pos : 0 < x' := lt_min (by positivity) (by norm_num)
    have hx'ne0 : x' ≠ 0 := ne_of_gt hx'pos
    have hx'ne1 : x' ≠ 1 := ne_of_lt (lt_of_le_of_lt (min_le_right _ _) (by norm_num))
    let p : CHScattered.Space h := (CHScattered.planeEquiv h).symm (x', y)
    have hp_plane : CHScattered.toPlane h p = (x', y) :=
      (CHScattered.planeEquiv h).apply_symm_apply _
    have hpF : p ∈ F := by
      left; left
      intro hpV
      have hp0 : p ∉ CHScattered.line h 0 := by
        change (CHScattered.toPlane h p).1 ≠ 0; rw [hp_plane]; exact hx'ne0
      have hp1 : p ∉ CHScattered.line h 1 := by
        change (CHScattered.toPlane h p).1 ≠ 1; rw [hp_plane]; exact hx'ne1
      have hle := hall p hpV hp0 hp1
      rw [hp_plane] at hle
      linarith
    refine ⟨(x', y), ⟨p, hpF, hp_plane⟩, ?_⟩
    rw [Prod.dist_eq, dist_self, max_eq_left (dist_nonneg)]
    rw [Real.dist_eq, zero_sub, abs_neg, abs_of_pos hx'pos]
    exact lt_of_le_of_lt (min_le_left _ _) (half_lt_self hε)
  have hdiff := CHScattered.countable_closure_sdiff_image h hFc
  have hsub_ray : (fun y : ℝ ↦ ((0 : ℝ), y)) '' Ioi (n : ℝ) ⊆
      closure (CHScattered.toPlane h '' F) \ CHScattered.toPlane h '' F := by
    rintro _ ⟨y, hy, rfl⟩
    exact ⟨hcl y hy, hmiss y hy⟩
  have hray_c : (Ioi (n : ℝ)).Countable := by
    have hinj : Function.Injective (fun y : ℝ ↦ ((0 : ℝ), y)) := fun _ _ h ↦ congrArg Prod.snd h
    exact (hdiff.mono hsub_ray).preimage hinj |>.mono (subset_preimage_image _ _)
  have hIoo_c : (Ioo (n : ℝ) ((n : ℝ) + 1)).Countable :=
    hray_c.mono fun y hy ↦ hy.1
  have hle : Cardinal.mk (Ioo (n : ℝ) ((n : ℝ) + 1)) ≤ Cardinal.aleph0 :=
    Cardinal.le_aleph0_iff_set_countable.mpr hIoo_c
  rw [Cardinal.mk_Ioo_real (by linarith : (n : ℝ) < (n : ℝ) + 1)] at hle
  exact Cardinal.aleph0_lt_continuum.not_ge hle

theorem single_not_firstCountableTopology :
    ¬ FirstCountableTopology (CHScattered.Single h) := by
  intro hfc
  obtain ⟨B, hB⟩ := (𝓝 (CollapseOne.pt : CHScattered.Single h)).exists_antitone_basis
  have hpick : ∀ n : ℕ, ∃ p, collapseOneMap (CHScattered.line h 0) p ∈ B n ∧
      p ∉ CHScattered.line h 0 ∧ (n : ℝ) < (CHScattered.toPlane h p).2 := fun n ↦ by
    obtain ⟨U, hUB, hUo, hptU⟩ := mem_nhds_iff.mp (hB.mem n)
    have hV : IsOpen (collapseOneMap (CHScattered.line h 0) ⁻¹' U) := isOpen_collapseOne_iff.mp hUo
    have hsub : CHScattered.line h 0 ⊆ collapseOneMap (CHScattered.line h 0) ⁻¹' U := fun p hp ↦ by
      change collapseOneMap (CHScattered.line h 0) p ∈ U
      rwa [collapseOneMap_eq_pt_iff.mpr hp]
    obtain ⟨p, hpV, hp0, _, hpn⟩ := exists_off_lines_large_snd h _ hV hsub n
    exact ⟨p, hUB hpV, hp0, hpn⟩
  choose p hpB hp0 hpn using hpick
  let E : Set (CHScattered.Space h) := range p
  have hEc : IsClosed E := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro x hxE
    let N : ℕ := Nat.floor (max 0 (CHScattered.toPlane h x).2) + 2
    let W : Set (CHScattered.Space h) :=
      (CHScattered.toPlane h ⁻¹' {q : ℝ × ℝ | q.2 < (N : ℝ)}) \
        (p '' (Finset.range N : Set ℕ))
    have hWo : IsOpen W :=
      (isOpen_Iio.preimage (continuous_snd.comp (CHScattered.continuous_toPlane h))).sdiff
        (((Finset.finite_toSet (Finset.range N)).image p).isClosed)
    refine ⟨W, ?_, hWo, ?_⟩
    · rintro y hyW ⟨n, rfl⟩
      by_cases hn : n < N
      · exact hyW.2 ⟨n, Finset.mem_coe.mpr (Finset.mem_range.mpr hn), rfl⟩
      · have h1 : (N : ℝ) ≤ (n : ℝ) := by exact_mod_cast le_of_not_gt hn
        have h2 : (CHScattered.toPlane h (p n)).2 < (N : ℝ) := hyW.1
        linarith [hpn n]
    · refine ⟨?_, fun ⟨n, _, hnx⟩ ↦ hxE ⟨n, hnx⟩⟩
      change (CHScattered.toPlane h x).2 < (N : ℝ)
      have hfl : max 0 (CHScattered.toPlane h x).2 <
          (Nat.floor (max 0 (CHScattered.toPlane h x).2) : ℝ) + 1 :=
        Nat.lt_floor_add_one _
      have hN : (N : ℝ) = (Nat.floor (max 0 (CHScattered.toPlane h x).2) : ℝ) + 2 := by
        dsimp only [N]; push_cast; ring
      linarith [le_max_right 0 (CHScattered.toPlane h x).2]
  have hdisj : Disjoint (CHScattered.line h 0) E := by
    rw [Set.disjoint_right]
    rintro _ ⟨n, rfl⟩
    exact hp0 n
  let V : Set (CHScattered.Single h) := collapseOneMap (CHScattered.line h 0) '' Eᶜ
  have hVo : IsOpen V :=
    isOpen_image_collapseOneMap_of_subset hEc.isOpen_compl
      (fun x hx hxE ↦ Set.disjoint_left.mp hdisj hx hxE)
  have hptV : CollapseOne.pt ∈ V := by
    obtain ⟨a, ha⟩ := CHScattered.nonempty_line h 0
    exact ⟨a, fun haE ↦ Set.disjoint_left.mp hdisj ha haE, collapseOneMap_eq_pt_iff.mpr ha⟩
  obtain ⟨n, hnV⟩ := hB.mem_iff.mp (hVo.mem_nhds hptV)
  have hmem : collapseOneMap (CHScattered.line h 0) (p n) ∈ V := hnV (hpB n)
  have hpre := preimage_image_collapseOneMap_of_subset (A := CHScattered.line h 0) (U := Eᶜ)
    (fun x hx hxE ↦ Set.disjoint_left.mp hdisj hx hxE)
  have hpEc : p n ∈ Eᶜ := by
    rw [← hpre]
    exact hmem
  exact hpEc ⟨n, rfl⟩

theorem double_not_firstCountableTopology :
    ¬ FirstCountableTopology (CHScattered.Double h) := by
  intro hfc
  obtain ⟨B, hB⟩ := (𝓝 (CollapseTwo.ptA : CHScattered.Double h)).exists_antitone_basis
  let q := collapseTwoMap (CHScattered.line h 0) (CHScattered.line h 1)
  have hpick : ∀ n : ℕ, ∃ p, q p ∈ B n ∧ p ∉ CHScattered.line h 0 ∧
      p ∉ CHScattered.line h 1 ∧ (n : ℝ) < (CHScattered.toPlane h p).2 := fun n ↦ by
    obtain ⟨U, hUB, hUo, hptU⟩ := mem_nhds_iff.mp (hB.mem n)
    have hV : IsOpen (q ⁻¹' U) := isOpen_collapseTwo_iff.mp hUo
    have hsub : CHScattered.line h 0 ⊆ q ⁻¹' U := fun p hp ↦ by
      change q p ∈ U
      simp only [q]
      rwa [collapseTwoMap_eq_ptA_iff.mpr hp]
    obtain ⟨p, hpV, hp0, hp1, hpn⟩ := exists_off_lines_large_snd h _ hV hsub n
    exact ⟨p, hUB hpV, hp0, hp1, hpn⟩
  choose p hpB hp0 hp1 hpn using hpick
  let E : Set (CHScattered.Space h) := range p
  have hEc : IsClosed E := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro x hxE
    let N : ℕ := Nat.floor (max 0 (CHScattered.toPlane h x).2) + 2
    let W : Set (CHScattered.Space h) :=
      (CHScattered.toPlane h ⁻¹' {r : ℝ × ℝ | r.2 < (N : ℝ)}) \
        (p '' (Finset.range N : Set ℕ))
    have hWo : IsOpen W :=
      (isOpen_Iio.preimage (continuous_snd.comp (CHScattered.continuous_toPlane h))).sdiff
        (((Finset.finite_toSet (Finset.range N)).image p).isClosed)
    refine ⟨W, ?_, hWo, ?_⟩
    · rintro y hyW ⟨n, rfl⟩
      by_cases hn : n < N
      · exact hyW.2 ⟨n, Finset.mem_coe.mpr (Finset.mem_range.mpr hn), rfl⟩
      · have h1 : (N : ℝ) ≤ (n : ℝ) := by exact_mod_cast le_of_not_gt hn
        have h2 : (CHScattered.toPlane h (p n)).2 < (N : ℝ) := hyW.1
        linarith [hpn n]
    · refine ⟨?_, fun ⟨n, _, hnx⟩ ↦ hxE ⟨n, hnx⟩⟩
      change (CHScattered.toPlane h x).2 < (N : ℝ)
      have hfl : max 0 (CHScattered.toPlane h x).2 <
          (Nat.floor (max 0 (CHScattered.toPlane h x).2) : ℝ) + 1 :=
        Nat.lt_floor_add_one _
      have hN : (N : ℝ) = (Nat.floor (max 0 (CHScattered.toPlane h x).2) : ℝ) + 2 := by
        dsimp only [N]; push_cast; ring
      linarith [le_max_right 0 (CHScattered.toPlane h x).2]
  have hdisj0 : Disjoint (CHScattered.line h 0) E := by
    rw [Set.disjoint_right]; rintro _ ⟨n, rfl⟩; exact hp0 n
  have hdisj1 : Disjoint (CHScattered.line h 1) E := by
    rw [Set.disjoint_right]; rintro _ ⟨n, rfl⟩; exact hp1 n
  let V : Set (CHScattered.Double h) := q '' Eᶜ
  have hVo : IsOpen V :=
    isOpen_image_collapseTwoMap_of_saturated (CHScattered.disjoint_lines h) hEc.isOpen_compl
      (Or.inl fun x hx hxE ↦ Set.disjoint_left.mp hdisj0 hx hxE)
      (Or.inl fun x hx hxE ↦ Set.disjoint_left.mp hdisj1 hx hxE)
  have hptV : CollapseTwo.ptA ∈ V := by
    obtain ⟨a, ha⟩ := CHScattered.nonempty_line h 0
    exact ⟨a, fun haE ↦ Set.disjoint_left.mp hdisj0 ha haE, collapseTwoMap_eq_ptA_iff.mpr ha⟩
  obtain ⟨n, hnV⟩ := hB.mem_iff.mp (hVo.mem_nhds hptV)
  have hmem : q (p n) ∈ V := hnV (hpB n)
  obtain ⟨z, hzEc, hzq⟩ := hmem
  have hpn_of : q (p n) = .of ⟨p n, hp0 n, hp1 n⟩ := collapseTwoMap_eq_of_iff.mpr rfl
  have hz_eq : z = p n := collapseTwoMap_eq_of_iff.mp (hzq.trans hpn_of)
  exact hzEc (hz_eq ▸ ⟨n, rfl⟩)

end CHScatteredClosures

/-! ### 9. `DiamondScatteredInterval` -/

namespace DiamondScatteredClosures

open TopologyByExample.Conj3ScatteredNormalZD
open OrdinalCombinatorics
open scoped unitInterval

variable (h : Diamond)

private theorem firstCountable_base : FirstCountableTopology (BaseSpace h) :=
  ⟨fun p ↦ (nhds_hasBasis_nhdSet (diamondData h) p).isCountablyGenerated⟩

theorem spaceTS_sequentialSpace : SequentialSpace (SpaceTS h) := by
  have : FirstCountableTopology (BaseSpace h) := firstCountable_base h
  exact sequentialSpace_of_coinduced (f := collapseOneMap (zeroFibre h))

theorem spaceNotTS_sequentialSpace : SequentialSpace (SpaceNotTS h) := by
  have : FirstCountableTopology (BaseSpace h) := firstCountable_base h
  exact sequentialSpace_of_coinduced (f := collapseTwoMap (zeroFibre h) (oneFibre h))

theorem spaceTS_not_sequentiallyDiscreteSpace : ¬ SequentiallyDiscreteSpace (SpaceTS h) := by
  have : SequentialSpace (SpaceTS h) := spaceTS_sequentialSpace h
  exact not_sequentiallyDiscreteSpace_of_sequential_not_discrete (SpaceTS.not_discreteTopology h)

theorem spaceNotTS_not_sequentiallyDiscreteSpace : ¬ SequentiallyDiscreteSpace (SpaceNotTS h) := by
  have : SequentialSpace (SpaceNotTS h) := spaceNotTS_sequentialSpace h
  exact not_sequentiallyDiscreteSpace_of_sequential_not_discrete (SpaceNotTS.not_discreteTopology h)

private theorem seqCompact_base : SeqCompactSpace (BaseSpace h) := by
  have : FirstCountableTopology (BaseSpace h) := firstCountable_base h
  refine ⟨fun u _ ↦ ?_⟩
  by_contra hno
  push Not at hno
  -- Every point `p` has an open nhd meeting `u` only finitely often, else `FirstCountableTopology`
  -- extracts a convergent subsequence.
  have hfin : ∀ p : BaseSpace h, ∃ U : Set (BaseSpace h), IsOpen U ∧ p ∈ U ∧
      {n : ℕ | u n ∈ U}.Finite := fun p ↦ by
    by_contra! hall
    obtain ⟨B, hB⟩ := (𝓝 p).exists_antitone_basis
    have hstep : ∀ k : ℕ, ∃ n : ℕ, (∀ m < k, m < n) ∧ u n ∈ B k := fun k ↦ by
      obtain ⟨U, hUB, hUo, hpU⟩ := mem_nhds_iff.mp (hB.mem k)
      have hinf : {n : ℕ | u n ∈ U}.Infinite := hall U hUo hpU
      obtain ⟨n, hnU, hnk⟩ := (hinf.sdiff (Finset.finite_toSet (Finset.range k))).nonempty
      refine ⟨n, fun m hm ↦ ?_, hUB hnU⟩
      by_contra hle
      exact hnk (Finset.mem_coe.mpr (Finset.mem_range.mpr (lt_of_le_of_lt (not_lt.mp hle) hm)))
    let φ : ℕ → ℕ := Nat.rec (hstep 0).choose fun k prev ↦
      ((hall (interior (B (k + 1))) isOpen_interior
        (mem_interior_iff_mem_nhds.mpr (hB.mem (k + 1)))).sdiff
          (Finset.finite_toSet (Finset.range (prev + 1)))).nonempty.choose
    have hφ_mono : StrictMono φ := strictMono_nat_of_lt_succ fun k ↦ by
      have hspec := ((hall (interior (B (k + 1))) isOpen_interior
        (mem_interior_iff_mem_nhds.mpr (hB.mem (k + 1)))).sdiff
          (Finset.finite_toSet (Finset.range (φ k + 1)))).nonempty.choose_spec
      by_contra hle
      exact hspec.2 (Finset.mem_coe.mpr (Finset.mem_range.mpr (Nat.lt_succ_of_le (not_lt.mp hle))))
    have hφ_mem : ∀ k, u (φ k) ∈ B k := fun k ↦ by
      cases k with
      | zero => exact (hstep 0).choose_spec.2
      | succ k =>
        exact interior_subset ((hall (interior (B (k + 1))) isOpen_interior
          (mem_interior_iff_mem_nhds.mpr (hB.mem (k + 1)))).sdiff
            (Finset.finite_toSet (Finset.range (φ k + 1)))).nonempty.choose_spec.1
    have hlim : Tendsto (u ∘ φ) atTop (𝓝 p) := by
      rw [hB.tendsto_right_iff]
      intro k _
      exact eventually_atTop.mpr ⟨k, fun n hn ↦ hB.antitone hn (hφ_mem n)⟩
    exact hno p (mem_univ p) φ hφ_mono hlim
  choose U hUo hpU hUfin using hfin
  let E : Set (BaseSpace h) := range u
  have hEc : E.Countable := countable_range u
  have hEcl : IsClosed E := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro p hpE
    let W : Set (BaseSpace h) := U p \ (u '' {n | u n ∈ U p})
    have hWo : IsOpen W := (hUo p).sdiff ((hUfin p).image u).isClosed
    refine ⟨W, ?_, hWo, ⟨hpU p, fun ⟨n, _, hnp⟩ ↦ hpE ⟨n, hnp⟩⟩⟩
    rintro _ hyW ⟨n, rfl⟩
    exact hyW.2 ⟨n, hyW.1, rfl⟩
  have hEcomp : IsCompact E := isCompact_of_isClosed_of_countable (diamondData h) hEcl hEc
  obtain ⟨F, hF⟩ := hEcomp.elim_finite_subcover U hUo (fun p _ ↦ mem_iUnion.mpr ⟨p, hpU p⟩)
  have hN_fin : (univ : Set ℕ).Finite := by
    refine (F.finite_toSet.biUnion fun p _ ↦ hUfin p).subset fun n _ ↦ ?_
    obtain ⟨p, hpF, hnp⟩ := mem_iUnion₂.mp (hF ⟨n, rfl⟩)
    exact mem_biUnion hpF hnp
  exact Set.infinite_univ hN_fin

private theorem seqCompact_of_surjective {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [SeqCompactSpace X] {f : X → Y} (hfc : Continuous f) (hfs : Function.Surjective f) :
    SeqCompactSpace Y := by
  refine ⟨fun u _ ↦ ?_⟩
  choose v hv using fun n ↦ hfs (u n)
  obtain ⟨x, _, φ, hφ, hlim⟩ := SeqCompactSpace.isSeqCompact_univ (x := v) (fun _ ↦ mem_univ _)
  refine ⟨f x, mem_univ _, φ, hφ, ?_⟩
  have heq : u ∘ φ = f ∘ (v ∘ φ) := funext fun n ↦ (hv (φ n)).symm
  rw [heq]
  exact (hfc.tendsto x).comp hlim

theorem spaceTS_seqCompactSpace : SeqCompactSpace (SpaceTS h) := by
  have : SeqCompactSpace (BaseSpace h) := seqCompact_base h
  exact seqCompact_of_surjective (continuous_collapseOneMap _)
    (collapseOneMap_surjective (nonempty_zeroFibre h))

theorem spaceNotTS_seqCompactSpace : SeqCompactSpace (SpaceNotTS h) := by
  have : SeqCompactSpace (BaseSpace h) := seqCompact_base h
  exact seqCompact_of_surjective (continuous_collapseTwoMap _ _)
    (collapseTwoMap_surjective (disjoint_zeroFibre_oneFibre h)
      (nonempty_zeroFibre h) (nonempty_oneFibre h))

private theorem separable_base : SeparableSpace (BaseSpace h) := by
  let D := diamondData h
  let Q : Set I := {t : I | (t : ℝ) ∈ range ((↑) : ℚ → ℝ)}
  have hQc : Q.Countable := (countable_range ((↑) : ℚ → ℝ)).preimage Subtype.val_injective
  let pick (t : I) : BaseSpace h :=
    (⟨D.coord.symm t, D.coord.symm t, 0, le_rfl⟩ : Point)
  have hpick_proj (t : I) : projOf D (pick t) = t := D.coord.apply_symm_apply t
  let C₀ : Set (BaseSpace h) := pick '' Q
  have hC₀c : C₀.Countable := hQc.image pick
  let F : Set (BaseSpace h) := closure C₀
  obtain ⟨K, α, hKcl, htail⟩ := exists_closed_tail D (isClosed_closure (s := C₀))
  have hKuniv : K = univ := by
    by_contra hne
    obtain ⟨t₀, ht₀⟩ := nonempty_compl.mpr hne
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hKcl.isOpen_compl t₀ ht₀
    -- Pick a nondegenerate closed interval `[a, b] ⊆ Metric.ball t₀ ε` inside `I`.
    let a : ℝ := max 0 ((t₀ : ℝ) - ε / 2)
    let b : ℝ := min 1 ((t₀ : ℝ) + ε / 2)
    have hab : a < b := by
      have ht0 := t₀.property.1
      have ht1 := t₀.property.2
      dsimp only [a, b]
      have h1 : (0 : ℝ) < 1 := zero_lt_one
      have h2 : (0 : ℝ) < (t₀ : ℝ) + ε / 2 := by linarith
      have h3 : (t₀ : ℝ) - ε / 2 < 1 := by linarith
      have h4 : (t₀ : ℝ) - ε / 2 < (t₀ : ℝ) + ε / 2 := by linarith
      exact lt_min (max_lt h1 h3) (max_lt h2 h4)
    let J : Set I := {t : I | (t : ℝ) ∈ Icc a b}
    have hJc : IsClosed J := isClosed_Icc.preimage continuous_subtypeVal
    have hJdisj : Disjoint J K := by
      refine disjoint_left.mpr fun t htJ htK ↦ ?_
      have hdist : dist t t₀ < ε := by
        change |(t : ℝ) - (t₀ : ℝ)| < ε
        rw [abs_lt]
        have hlo : (t₀ : ℝ) - ε / 2 ≤ (t : ℝ) := (le_max_right _ _).trans htJ.1
        have hhi : (t : ℝ) ≤ (t₀ : ℝ) + ε / 2 := htJ.2.trans (min_le_right _ _)
        exact ⟨by linarith, by linarith⟩
      exact hball hdist htK
    let E : Set (BaseSpace h) := F ∩ projOf D ⁻¹' J
    have hEcl : IsClosed E := isClosed_closure.inter (hJc.preimage (continuous_projOf D))
    have hEsub : E ⊆ belowOf D α := by
      intro p ⟨hpF, hpJ⟩
      by_contra hnot
      have hmem : p ∈ F \ belowOf D α := ⟨hpF, hnot⟩
      rw [htail] at hmem
      exact Set.disjoint_left.mp hJdisj hpJ hmem.1
    have hEc : E.Countable := (countable_below α).mono hEsub
    have hEcomp : IsCompact E := isCompact_of_isClosed_of_countable D hEcl hEc
    have himg_cl : IsClosed (projOf D '' E) := (hEcomp.image (continuous_projOf D)).isClosed
    have hJsub : J ⊆ projOf D '' E := by
      intro t htJ
      rw [← himg_cl.closure_eq, Metric.mem_closure_iff]
      intro δ hδ
      let lo : ℝ := max a ((t : ℝ) - δ / 2)
      let hi : ℝ := min b ((t : ℝ) + δ / 2)
      have hlohi : lo < hi := by
        dsimp only [lo, hi]
        have h1 : a < (t : ℝ) + δ / 2 := by linarith [htJ.1]
        have h2 : (t : ℝ) - δ / 2 < b := by linarith [htJ.2]
        have h3 : (t : ℝ) - δ / 2 < (t : ℝ) + δ / 2 := by linarith
        exact lt_min (max_lt hab h2) (max_lt h1 h3)
      obtain ⟨q, hqlo, hqhi⟩ := exists_rat_btwn hlohi
      have hqI : (q : ℝ) ∈ Icc (0 : ℝ) 1 :=
        ⟨(le_max_left 0 _).trans ((le_max_left a _).trans hqlo.le),
         (hqhi.le.trans (min_le_left b _)).trans (min_le_left 1 _)⟩
      let qt : I := ⟨(q : ℝ), hqI⟩
      have hqtQ : qt ∈ Q := ⟨q, rfl⟩
      have hqtJ : qt ∈ J :=
        ⟨(le_max_left a _).trans hqlo.le, hqhi.le.trans (min_le_left b _)⟩
      refine ⟨qt, ⟨pick qt, ⟨subset_closure ⟨qt, hqtQ, rfl⟩, ?_⟩, hpick_proj qt⟩, ?_⟩
      · change projOf D (pick qt) ∈ J
        rwa [hpick_proj]
      · change |(t : ℝ) - (q : ℝ)| < δ
        rw [abs_lt]
        have h1 : (t : ℝ) - δ / 2 < (q : ℝ) := (le_max_right a _).trans_lt hqlo
        have h2 : (q : ℝ) < (t : ℝ) + δ / 2 := hqhi.trans_le (min_le_right b _)
        exact ⟨by linarith, by linarith⟩
    have hJc_count : J.Countable := (hEc.image (projOf D)).mono hJsub
    have hIcc_c : (Icc a b).Countable := by
      have heq : Icc a b = Subtype.val '' J := by
        ext r
        constructor
        · intro hr
          have hrI : r ∈ Icc (0 : ℝ) 1 :=
            ⟨(le_max_left 0 _).trans hr.1, hr.2.trans (min_le_left 1 _)⟩
          exact ⟨⟨r, hrI⟩, hr, rfl⟩
        · rintro ⟨t, ht, rfl⟩; exact ht
      rw [heq]
      exact hJc_count.image Subtype.val
    have hle : Cardinal.mk (Icc a b) ≤ Cardinal.aleph0 :=
      Cardinal.le_aleph0_iff_set_countable.mpr hIcc_c
    rw [Cardinal.mk_Icc_real hab] at hle
    exact Cardinal.aleph0_lt_continuum.not_ge hle
  have hFc : Fᶜ.Countable := by
    refine (countable_below α).mono fun p hpF ↦ ?_
    by_contra hnot
    have hmem : p ∈ projOf D ⁻¹' K \ belowOf D α := ⟨hKuniv ▸ mem_univ _, hnot⟩
    rw [← htail] at hmem
    exact hpF hmem.1
  refine ⟨⟨C₀ ∪ Fᶜ, hC₀c.union hFc, ?_⟩⟩
  rw [dense_iff_closure_eq, closure_union]
  apply eq_univ_of_forall
  intro x
  by_cases hx : x ∈ F
  · exact Or.inl hx
  · exact Or.inr (subset_closure hx)

theorem spaceTS_separableSpace : SeparableSpace (SpaceTS h) := by
  have : SeparableSpace (BaseSpace h) := separable_base h
  exact separableSpace_of_surjective (continuous_collapseOneMap _)
    (collapseOneMap_surjective (nonempty_zeroFibre h))

theorem spaceNotTS_separableSpace : SeparableSpace (SpaceNotTS h) := by
  have : SeparableSpace (BaseSpace h) := separable_base h
  exact separableSpace_of_surjective (continuous_collapseTwoMap _ _)
    (collapseTwoMap_surjective (disjoint_zeroFibre_oneFibre h)
      (nonempty_zeroFibre h) (nonempty_oneFibre h))

theorem spaceTS_card : Cardinal.mk (SpaceTS h) = Cardinal.continuum := by
  have hch : Cardinal.continuum.{0} = Cardinal.aleph 1 := Diamond.continuum_hypothesis h
  apply le_antisymm
  · have hsurj := collapseOneMap_surjective (nonempty_zeroFibre h)
    calc Cardinal.mk (SpaceTS h) ≤ Cardinal.mk (BaseSpace h) := Cardinal.mk_le_of_surjective hsurj
      _ = Cardinal.aleph 1 := cardinal_point
      _ = Cardinal.continuum := hch.symm
  · let D := diamondData h
    let f : Ioo (0 : ℝ) 1 → SpaceTS h := fun r ↦
      let t : I := ⟨r.val, r.property.1.le, r.property.2.le⟩
      collapseOneMap (zeroFibre h) (⟨D.coord.symm t, D.coord.symm t, 0, le_rfl⟩ : Point)
    have hf : Function.Injective f := by
      intro r1 r2 hr
      let t1 : I := ⟨r1.val, r1.property.1.le, r1.property.2.le⟩
      let t2 : I := ⟨r2.val, r2.property.1.le, r2.property.2.le⟩
      let p1 : BaseSpace h := (⟨D.coord.symm t1, D.coord.symm t1, 0, le_rfl⟩ : Point)
      let p2 : BaseSpace h := (⟨D.coord.symm t2, D.coord.symm t2, 0, le_rfl⟩ : Point)
      have hp1 : p1 ∉ zeroFibre h := by
        intro hmem
        have : t1 = 0 := (D.coord.apply_symm_apply t1).symm.trans hmem
        have h0 : r1.val = 0 := congrArg Subtype.val this
        linarith [r1.property.1]
      have hp2 : p2 ∉ zeroFibre h := by
        intro hmem
        have : t2 = 0 := (D.coord.apply_symm_apply t2).symm.trans hmem
        have h0 : r2.val = 0 := congrArg Subtype.val this
        linarith [r2.property.1]
      have he1 : f r1 = .of ⟨p1, hp1⟩ := collapseOneMap_eq_of_iff.mpr rfl
      have he2 : f r2 = .of ⟨p2, hp2⟩ := collapseOneMap_eq_of_iff.mpr rfl
      rw [he1, he2] at hr
      have hp12 : p1 = p2 := congrArg Subtype.val (CollapseOne.of.inj hr)
      have ht12 : t1 = t2 := by
        have h1 : projOf D p1 = t1 := D.coord.apply_symm_apply t1
        have h2 : projOf D p2 = t2 := D.coord.apply_symm_apply t2
        rw [← h1, ← h2, hp12]
      have hr12 : r1.val = r2.val := congrArg (fun z : I ↦ (z : ℝ)) ht12
      exact Subtype.ext hr12
    rw [← Cardinal.mk_Ioo_real zero_lt_one]
    exact Cardinal.mk_le_of_injective hf

theorem spaceNotTS_card : Cardinal.mk (SpaceNotTS h) = Cardinal.continuum := by
  have hch : Cardinal.continuum.{0} = Cardinal.aleph 1 := Diamond.continuum_hypothesis h
  apply le_antisymm
  · have hsurj := collapseTwoMap_surjective (disjoint_zeroFibre_oneFibre h)
      (nonempty_zeroFibre h) (nonempty_oneFibre h)
    calc Cardinal.mk (SpaceNotTS h) ≤ Cardinal.mk (BaseSpace h) :=
          Cardinal.mk_le_of_surjective hsurj
      _ = Cardinal.aleph 1 := cardinal_point
      _ = Cardinal.continuum := hch.symm
  · let D := diamondData h
    let f : Ioo (0 : ℝ) 1 → SpaceNotTS h := fun r ↦
      let t : I := ⟨r.val, r.property.1.le, r.property.2.le⟩
      collapseTwoMap (zeroFibre h) (oneFibre h)
        (⟨D.coord.symm t, D.coord.symm t, 0, le_rfl⟩ : Point)
    have hf : Function.Injective f := by
      intro r1 r2 hr
      let t1 : I := ⟨r1.val, r1.property.1.le, r1.property.2.le⟩
      let t2 : I := ⟨r2.val, r2.property.1.le, r2.property.2.le⟩
      let p1 : BaseSpace h := (⟨D.coord.symm t1, D.coord.symm t1, 0, le_rfl⟩ : Point)
      let p2 : BaseSpace h := (⟨D.coord.symm t2, D.coord.symm t2, 0, le_rfl⟩ : Point)
      have hp10 : p1 ∉ zeroFibre h := fun hmem ↦ by
        have h0 : r1.val = 0 := congrArg Subtype.val ((D.coord.apply_symm_apply t1).symm.trans hmem)
        linarith [r1.property.1]
      have hp11 : p1 ∉ oneFibre h := fun hmem ↦ by
        have h1 : r1.val = 1 := congrArg Subtype.val ((D.coord.apply_symm_apply t1).symm.trans hmem)
        linarith [r1.property.2]
      have hp20 : p2 ∉ zeroFibre h := fun hmem ↦ by
        have h0 : r2.val = 0 := congrArg Subtype.val ((D.coord.apply_symm_apply t2).symm.trans hmem)
        linarith [r2.property.1]
      have hp21 : p2 ∉ oneFibre h := fun hmem ↦ by
        have h1 : r2.val = 1 := congrArg Subtype.val ((D.coord.apply_symm_apply t2).symm.trans hmem)
        linarith [r2.property.2]
      have he1 : f r1 = .of ⟨p1, hp10, hp11⟩ := collapseTwoMap_eq_of_iff.mpr rfl
      have he2 : f r2 = .of ⟨p2, hp20, hp21⟩ := collapseTwoMap_eq_of_iff.mpr rfl
      rw [he1, he2] at hr
      have hp12 : p1 = p2 := congrArg Subtype.val (CollapseTwo.of.inj hr)
      have ht12 : t1 = t2 := by
        have h1 : projOf D p1 = t1 := D.coord.apply_symm_apply t1
        have h2 : projOf D p2 = t2 := D.coord.apply_symm_apply t2
        rw [← h1, ← h2, hp12]
      have hr12 : r1.val = r2.val := congrArg (fun z : I ↦ (z : ℝ)) ht12
      exact Subtype.ext hr12
    rw [← Cardinal.mk_Ioo_real zero_lt_one]
    exact Cardinal.mk_le_of_injective hf

end DiamondScatteredClosures

/-! ### 10. `StationaryGraphQuotients` -/

namespace StationaryGraphClosures

open TopologyByExample.StationaryGraph
open TopologyByExample.Conj3ScatteredNormalZD
open scoped unitInterval

private theorem card_halfFibre_gt_continuum :
    Cardinal.continuum < Cardinal.mk (StationaryGraph.fibre ⟨1 / 2, by norm_num, by norm_num⟩) := by
  let t : I := ⟨1 / 2, by norm_num, by norm_num⟩
  let S : Set StationaryOrdinal.Index := idx StationaryOrdinal.frame '' StationaryGraph.fibre t
  have hcof : IsCofinal S := fun b ↦ by
    obtain ⟨x, hbx, hxt⟩ := exists_above_height (F := StationaryOrdinal.frame) t b
    exact ⟨idx StationaryOrdinal.frame x, ⟨x, hxt, rfl⟩, hbx.le⟩
  have hle : Order.cof StationaryOrdinal.Index ≤ Cardinal.mk S :=
    Order.cof_le hcof
  have hScard : Cardinal.mk S ≤ Cardinal.mk (StationaryGraph.fibre t) :=
    Cardinal.mk_image_le
  have hcof_gt : Cardinal.continuum < Order.cof StationaryOrdinal.Index := by
    have hreg : StationaryOrdinal.height.IsRegular :=
      Cardinal.isRegular_succ (Cardinal.isRegular_succ Cardinal.aleph0_le_continuum).aleph0_le
    have heq : Order.cof StationaryOrdinal.Index = StationaryOrdinal.height :=
      (Ordinal.cof_toType _).trans hreg.cof_ord
    rw [heq]
    exact (Order.lt_succ Cardinal.continuum).trans (Order.lt_succ StationaryOrdinal.width)
  exact hcof_gt.trans_le (hle.trans hScard)

theorem spaceTS_not_card_c :
    ¬ (Cardinal.mk StationaryGraph.SpaceTS = Cardinal.continuum) := by
  intro heq
  let t : I := ⟨1 / 2, by norm_num, by norm_num⟩
  let f : StationaryGraph.fibre t → StationaryGraph.SpaceTS :=
    fun x ↦ collapseOneMap (StationaryGraph.fibre 0) x.val
  have hf : Function.Injective f := by
    intro a b hab
    have ha : a.val ∉ StationaryGraph.fibre 0 := fun h ↦ by
      have h0 : ((0 : I) : ℝ) = ((t : I) : ℝ) :=
        congrArg Subtype.val ((show height _ a.val = 0 from h).symm.trans a.property)
      norm_num [t] at h0
    have hb : b.val ∉ StationaryGraph.fibre 0 := fun h ↦ by
      have h0 : ((0 : I) : ℝ) = ((t : I) : ℝ) :=
        congrArg Subtype.val ((show height _ b.val = 0 from h).symm.trans b.property)
      norm_num [t] at h0
    have ea : f a = .of ⟨a.val, ha⟩ := collapseOneMap_eq_of_iff.mpr rfl
    have eb : f b = .of ⟨b.val, hb⟩ := collapseOneMap_eq_of_iff.mpr rfl
    rw [ea, eb] at hab
    have hval : a.val = b.val :=
      congrArg (fun z : {x : StationaryGraph.Base // x ∉ StationaryGraph.fibre 0} ↦ z.val)
        (CollapseOne.of.inj hab)
    exact Subtype.ext hval
  have hle : Cardinal.mk (StationaryGraph.fibre t) ≤ Cardinal.continuum :=
    heq ▸ Cardinal.mk_le_of_injective hf
  exact card_halfFibre_gt_continuum.not_ge hle

theorem spaceNotTS_not_card_c :
    ¬ (Cardinal.mk StationaryGraph.SpaceNotTS = Cardinal.continuum) := by
  intro heq
  let t : I := ⟨1 / 2, by norm_num, by norm_num⟩
  let f : StationaryGraph.fibre t → StationaryGraph.SpaceNotTS :=
    fun x ↦ collapseTwoMap (StationaryGraph.fibre 0) (StationaryGraph.fibre 1) x.val
  have hf : Function.Injective f := by
    intro a b hab
    have ha0 : a.val ∉ StationaryGraph.fibre 0 := fun h ↦ by
      have h0 : ((0 : I) : ℝ) = ((t : I) : ℝ) :=
        congrArg Subtype.val ((show height _ a.val = 0 from h).symm.trans a.property)
      norm_num [t] at h0
    have ha1 : a.val ∉ StationaryGraph.fibre 1 := fun h ↦ by
      have h1 : ((1 : I) : ℝ) = ((t : I) : ℝ) :=
        congrArg Subtype.val ((show height _ a.val = 1 from h).symm.trans a.property)
      norm_num [t] at h1
    have hb0 : b.val ∉ StationaryGraph.fibre 0 := fun h ↦ by
      have h0 : ((0 : I) : ℝ) = ((t : I) : ℝ) :=
        congrArg Subtype.val ((show height _ b.val = 0 from h).symm.trans b.property)
      norm_num [t] at h0
    have hb1 : b.val ∉ StationaryGraph.fibre 1 := fun h ↦ by
      have h1 : ((1 : I) : ℝ) = ((t : I) : ℝ) :=
        congrArg Subtype.val ((show height _ b.val = 1 from h).symm.trans b.property)
      norm_num [t] at h1
    have ea : f a = .of ⟨a.val, ha0, ha1⟩ := collapseTwoMap_eq_of_iff.mpr rfl
    have eb : f b = .of ⟨b.val, hb0, hb1⟩ := collapseTwoMap_eq_of_iff.mpr rfl
    rw [ea, eb] at hab
    have hval : a.val = b.val :=
      congrArg (fun z : {x : StationaryGraph.Base //
          x ∉ StationaryGraph.fibre 0 ∧ x ∉ StationaryGraph.fibre 1} ↦ z.val)
        (CollapseTwo.of.inj hab)
    exact Subtype.ext hval
  have hle : Cardinal.mk (StationaryGraph.fibre t) ≤ Cardinal.continuum :=
    heq ▸ Cardinal.mk_le_of_injective hf
  exact card_halfFibre_gt_continuum.not_ge hle

private theorem exists_upper_bound_of_countable {S : Set StationaryOrdinal.Index}
    (hSc : S.Countable) : ∃ b : StationaryOrdinal.Index, ∀ y ∈ S, y < b := by
  have hnot_cof : ¬ IsCofinal S := by
    intro hcof
    have hle := Order.cof_le hcof
    have hScard : Cardinal.mk S ≤ Cardinal.aleph0 :=
      Cardinal.le_aleph0_iff_set_countable.mpr hSc
    have hreg : StationaryOrdinal.height.IsRegular :=
      Cardinal.isRegular_succ (Cardinal.isRegular_succ Cardinal.aleph0_le_continuum).aleph0_le
    have hcof_eq : Order.cof StationaryOrdinal.Index = StationaryOrdinal.height :=
      (Ordinal.cof_toType _).trans hreg.cof_ord
    have hgt : Cardinal.aleph0 < StationaryOrdinal.height :=
      (Cardinal.aleph0_le_continuum.trans_lt (Order.lt_succ Cardinal.continuum)).trans
        (Order.lt_succ StationaryOrdinal.width)
    exact hgt.not_ge (hcof_eq ▸ hle.trans hScard)
  rw [IsCofinal] at hnot_cof
  push Not at hnot_cof
  obtain ⟨b, hb⟩ := hnot_cof
  exact ⟨b, hb⟩

private theorem exists_uncountable_disjoint_open_base :
    ∃ (ι : Type) (_ : ¬ Countable ι) (U : ι → Set StationaryGraph.Base),
      (∀ i, IsOpen (U i) ∧ (U i).Nonempty ∧
        Disjoint (U i) (StationaryGraph.fibre 0) ∧ Disjoint (U i) (StationaryGraph.fibre 1)) ∧
      Pairwise (fun i j ↦ Disjoint (U i) (U j)) := by
  let t : I := ⟨1 / 2, by norm_num, by norm_num⟩
  let V : Set I := {r : I | 0 < (r : ℝ) ∧ (r : ℝ) < 1}
  have hVo : IsOpen V :=
    (isOpen_Ioi.preimage continuous_subtypeVal).inter (isOpen_Iio.preimage continuous_subtypeVal)
  have htV : t ∈ V := ⟨by norm_num [t], by norm_num [t]⟩
  let nextPt (S : Set StationaryOrdinal.Index) (hSc : S.Countable) :
      {p : StationaryOrdinal.Index × StationaryGraph.Base //
        (∀ y ∈ S, y < p.1) ∧ p.1 < idx StationaryOrdinal.frame p.2 ∧
        height StationaryOrdinal.frame p.2 = t} :=
    let b := (exists_upper_bound_of_countable hSc).choose
    let hb := (exists_upper_bound_of_countable hSc).choose_spec
    let x := (exists_above_height (F := StationaryOrdinal.frame) t b).choose
    let hx := (exists_above_height (F := StationaryOrdinal.frame) t b).choose_spec
    ⟨(b, x), hb, hx.1, hx.2⟩
  let recStep (α : OrdinalCombinatorics.OmegaOne)
      (f : (β : OrdinalCombinatorics.OmegaOne) → β < α →
        StationaryOrdinal.Index × StationaryGraph.Base) :
      StationaryOrdinal.Index × StationaryGraph.Base :=
    (nextPt (range (fun β : Iio α ↦ idx StationaryOrdinal.frame (f β.val β.property).2))
      (countable_range _)).val
  let p : OrdinalCombinatorics.OmegaOne → StationaryOrdinal.Index × StationaryGraph.Base :=
    wellFounded_lt.fix recStep
  have hp_spec (α : OrdinalCombinatorics.OmegaOne) :
      (∀ β < α, idx StationaryOrdinal.frame (p β).2 < (p α).1) ∧
      (p α).1 < idx StationaryOrdinal.frame (p α).2 ∧
      height StationaryOrdinal.frame (p α).2 = t := by
    have hfix : p α = recStep α (fun β _ ↦ p β) := wellFounded_lt.fix_eq recStep α
    rw [hfix]
    have hprop := (nextPt (range (fun β : Iio α ↦ idx StationaryOrdinal.frame (p β.val).2))
      (countable_range _)).property
    exact ⟨fun β hβα ↦ hprop.1 _ ⟨⟨β, hβα⟩, rfl⟩, hprop.2.1, hprop.2.2⟩
  have hunc : ¬ Countable OrdinalCombinatorics.OmegaOne := by
    intro hc
    have hle : Cardinal.mk OrdinalCombinatorics.OmegaOne ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0
    have heq : Cardinal.mk OrdinalCombinatorics.OmegaOne = Cardinal.aleph 1 := by
      simpa only [Nat.cast_zero, zero_add] using RudinDowker.cardinal_index 0
    rw [heq] at hle
    exact Cardinal.aleph0_lt_aleph_one.not_ge hle
  let U (α : OrdinalCombinatorics.OmegaOne) : Set StationaryGraph.Base :=
    box StationaryOrdinal.frame (p α).1 (idx StationaryOrdinal.frame (p α).2) V
  refine ⟨OrdinalCombinatorics.OmegaOne, hunc, U, fun α ↦ ?_, fun α β hαβ ↦ ?_⟩
  · refine ⟨isOpen_box _ _ hVo,
      ⟨(p α).2, (hp_spec α).2.1, le_rfl, (hp_spec α).2.2 ▸ htV⟩, ?_, ?_⟩
    · refine disjoint_left.mpr fun z hz hz0 ↦ ?_
      have h0 : (height StationaryOrdinal.frame z : ℝ) = 0 := congrArg Subtype.val hz0
      linarith [hz.2.2.1]
    · refine disjoint_left.mpr fun z hz hz1 ↦ ?_
      have h1 : (height StationaryOrdinal.frame z : ℝ) = 1 := congrArg Subtype.val hz1
      linarith [hz.2.2.2]
  · rcases lt_or_gt_of_ne hαβ with hlt | hgt
    · refine disjoint_left.mpr fun z hzα hzβ ↦ ?_
      have h1 := hzα.2.1
      have h2 := (hp_spec β).1 α hlt
      have h3 := hzβ.1
      exact (lt_of_le_of_lt h1 (h2.trans h3)).false
    · refine disjoint_left.mpr fun z hzα hzβ ↦ ?_
      have h1 := hzβ.2.1
      have h2 := (hp_spec α).1 β hgt
      have h3 := hzα.1
      exact (lt_of_le_of_lt h1 (h2.trans h3)).false

theorem spaceTS_not_ccc :
    ¬ ∀ S : Set (Set StationaryGraph.SpaceTS),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro hccc
  obtain ⟨ι, hι, U, hU, hdisj⟩ := exists_uncountable_disjoint_open_base
  let q := collapseOneMap (StationaryGraph.fibre 0)
  let V (i : ι) : Set StationaryGraph.SpaceTS := q '' U i
  have hVo (i : ι) : IsOpen (V i) := isOpen_image_collapseOneMap_of_disjoint (hU i).1 (hU i).2.2.1
  have hVne (i : ι) : (V i).Nonempty := (hU i).2.1.image q
  have hVdisj : Pairwise (fun i j ↦ Disjoint (V i) (V j)) := fun i j hij ↦
    disjoint_image_collapseOneMap_of_disjoint (hdisj hij) (hU j).2.2.1
  have hVinj : Function.Injective V := fun i j hij ↦ by
    by_contra hne
    obtain ⟨x, hx⟩ := hVne i
    exact Set.disjoint_left.mp (hVdisj hne) hx (hij ▸ hx)
  have hSc : (range V).Countable := hccc (range V) (by
    rintro _ ⟨i, rfl⟩; exact ⟨hVo i, hVne i⟩) (by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hne
    exact hVdisj fun hij ↦ hne (hij ▸ rfl))
  have : Countable (range V) := hSc.to_subtype
  exact hι (Function.Injective.countable (f := fun i : ι ↦ (⟨V i, i, rfl⟩ : range V))
    fun i j h ↦ hVinj (congrArg Subtype.val h))

theorem spaceNotTS_not_ccc :
    ¬ ∀ S : Set (Set StationaryGraph.SpaceNotTS),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro hccc
  obtain ⟨ι, hι, U, hU, hdisj⟩ := exists_uncountable_disjoint_open_base
  let q := collapseTwoMap (StationaryGraph.fibre 0) (StationaryGraph.fibre 1)
  have h01 : Disjoint (StationaryGraph.fibre 0) (StationaryGraph.fibre 1) :=
    disjoint_left.2 fun _ hx hy ↦ zero_ne_one ((show height _ _ = 0 from hx).symm.trans hy)
  let V (i : ι) : Set StationaryGraph.SpaceNotTS := q '' U i
  have hVo (i : ι) : IsOpen (V i) :=
    isOpen_image_collapseTwoMap_of_saturated h01 (hU i).1
      (Or.inr (hU i).2.2.1) (Or.inr (hU i).2.2.2)
  have hVne (i : ι) : (V i).Nonempty := (hU i).2.1.image q
  have hVdisj : Pairwise (fun i j ↦ Disjoint (V i) (V j)) := fun i j hij ↦ by
    dsimp only
    rw [Set.disjoint_left]
    rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, hxy⟩
    have hx0 : x ∉ StationaryGraph.fibre 0 := Set.disjoint_left.mp (hU i).2.2.1 hx
    have hx1 : x ∉ StationaryGraph.fibre 1 := Set.disjoint_left.mp (hU i).2.2.2 hx
    have ex : q x = .of ⟨x, hx0, hx1⟩ := collapseTwoMap_eq_of_iff.mpr rfl
    have heq : y = x := collapseTwoMap_eq_of_iff.mp (hxy.trans ex)
    exact Set.disjoint_left.mp (hdisj hij) hx (heq ▸ hy)
  have hVinj : Function.Injective V := fun i j hij ↦ by
    by_contra hne
    obtain ⟨x, hx⟩ := hVne i
    exact Set.disjoint_left.mp (hVdisj hne) hx (hij ▸ hx)
  have hSc : (range V).Countable := hccc (range V) (by
    rintro _ ⟨i, rfl⟩; exact ⟨hVo i, hVne i⟩) (by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hne
    exact hVdisj fun hij ↦ hne (hij ▸ rfl))
  have : Countable (range V) := hSc.to_subtype
  exact hι (Function.Injective.countable (f := fun i : ι ↦ (⟨V i, i, rfl⟩ : range V))
    fun i j h ↦ hVinj (congrArg Subtype.val h))

end StationaryGraphClosures

end TopologyByExample.MediumCluster1MainClosures
