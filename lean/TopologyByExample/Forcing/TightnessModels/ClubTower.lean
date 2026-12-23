/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Class
public import TopologyByExample.Forcing.TightnessModels.UniformisingTowerIn
public import TopologyByExample.Forcing.TightnessModels.ClubFamily
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The uniformising tower given by the graphs of partial functions

The graphs of the partial functions which increase along a tower become an increasing tower of
subsets of `ω` if the pairs of natural numbers are enumerated. A closed unbounded set `C` and a
relation `h` give a family of functions. If this family can be separated by a set, then a set
agrees with `h` on the differences of the tower along `C`. The family avoids small slaloms in each
larger model whose functions are localized by the first model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LevelCoding

open TransitiveModel PartitionForcing CreatureQSet Filter
open CreatureModel (Splits)

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
  {C h B f y φ : ZFSet.{u}} {P : ℕ → ℕ}

/-- The new family avoids slaloms in a larger model which has the same `ω₁` and whose functions are
localized by the first model. -/
theorem IsLevelTower.avoiding (hT : IsLevelTower M P φ B f y) {t s c : ℕ → ℕ}
    (hφ : ∀ S, Slim M ZFSet.omega t S → ∃ v ∈ aleph1In M, ZFSet.pair v S ∈ φ) (hMN : M ⊆ N)
    (h1 : aleph1In N = aleph1In M) (hC : C ∈ N) (hCI : C ⊆ aleph1In M) (hh : h ∈ N)
    {𝒲 : WidthClass M} {𝓑 : (ℕ → ℕ) → Prop} (hL : LocalizesIn 𝒲 𝓑 M N)
    (hpow : ∀ b, 𝓑 b → 𝓑 fun n ↦ 2 ^ b n) (hPb : 𝓑 P) {π γ δ : ZFSet.{u}} (hπ : Width M P π)
    (hγ : Width M c γ) (hc : Grows c) (hc1 : ∀ n, 1 ≤ c n) (hcw : 𝒲.Wide c) (hδ : Width M s δ)
    (hs : ∀ n, s n * c n ≤ t n) :
    Avoiding N s (clubFamily (aleph1In M) C h B f y) := by
  intro S hS
  have hx := hT.isFamily hMN h1 hC hCI hh
  have hω := omega_mem (M := M)
  have hπV := hπ.mem
  let F := ZFSet.pairSep (fun j a ↦ ∀ b ∈ ZFSet.omega.{u}, ZFSet.pair j b ∈ π → a ∈ b)
    ZFSet.omega ZFSet.omega
  have hF : F ∈ M := pairSep_mem (by zfdef) hω hω
  have hFi {j : ℕ} {a} : ZFSet.pair (zfNat j) a ∈ F ↔ a ∈ zfNat (P j) := by
    constructor
    · intro h
      obtain ⟨_, -, _, -, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h _ (zfNat_mem_omega _) (hπ.val j)
    · intro h
      exact ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega j, a,
        isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) h, rfl, fun b _ hb ↦ hπ.eq hb ▸ h⟩
  have hFb : BoundedIn 𝓑 F := ⟨P, hPb, fun n ↦ by
    have : slice F n = {a | a ∈ zfNat (P n)} := Set.ext fun a ↦ hFi
    rw [this]
    exact (size_zfNat (P n)).le⟩
  obtain ⟨T, hTs, hST⟩ := hL.cover subset_rfl hMN hδ hγ hc hc1 hpow hcw omega_mem hF hFb
    (U := S ∩ F) ⟨inter_mem hS.mem (hMN hF), fun z hz ↦ hS.sub (ZFSet.mem_inter.mp hz).1, fun n ↦
      (Set.encard_le_encard (slice_mono (fun z hz ↦ (ZFSet.mem_inter.mp hz).1) n)).trans
        (hS.bound n)⟩ fun z hz ↦ (ZFSet.mem_inter.mp hz).2
  obtain ⟨v, hv, hvT⟩ := hφ T (hTs.mono hs)
  refine ⟨insert v v, h1 ▸ isLimitOrdinal_aleph1In.2.2 v hv, fun l hl hvl ↦ ?_⟩
  filter_upwards [hT.misses hCI (h := h) hvT (h1 ▸ hl) (hvl (ZFSet.mem_insert v v))]
    with j hj a ha haS
  obtain ⟨b, hb, hu⟩ := hx.val l hl j
  obtain rfl := (hu a).mp ha
  exact hj _ ha (hST (ZFSet.mem_inter.mpr ⟨haS, hFi.mpr (zfNat_mem_iff.mpr hb)⟩))

/-- The numbers of pairs, as natural numbers. -/
private theorem exists_number {e : ZFSet.{u}}
    (hef : ZFSet.IsFunc (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega e)
    (hinj : ∀ x₁ ∈ ZFSet.prod ZFSet.omega ZFSet.omega, ∀ x₂ ∈ ZFSet.prod ZFSet.omega ZFSet.omega,
      ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair x₁ n ∈ e → ZFSet.pair x₂ n ∈ e → x₁ = x₂) :
    ∃ c : ℕ × ℕ → ℕ, Function.Injective c ∧ ∀ k a n, ZFSet.pair (ZFSet.pair (zfNat k) (zfNat a)) n ∈
      e ↔ n = zfNat (c (k, a)) := by
  have hp (k a : ℕ) : ZFSet.pair (zfNat.{u} k) (zfNat a) ∈ ZFSet.prod ZFSet.omega ZFSet.omega :=
    ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, zfNat_mem_omega a⟩
  have h (q : ℕ × ℕ) : ∃ m : ℕ, ∀ n, ZFSet.pair (ZFSet.pair (zfNat q.1) (zfNat q.2)) n ∈ e ↔
      n = zfNat m := by
    obtain ⟨n, hn, hu⟩ := hef.2 _ (hp q.1 q.2)
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hef.1 hn)).2
    exact ⟨m, fun n ↦ ⟨hu n, fun h ↦ h ▸ hn⟩⟩
  choose c hc using h
  refine ⟨c, fun q q' hq ↦ ?_, fun k a n ↦ hc (k, a) n⟩
  have := hinj _ (hp q.1 q.2) _ (hp q'.1 q'.2) _ (zfNat_mem_omega (c q)) ((hc q _).mpr rfl)
    ((hc q' _).mpr (hq ▸ rfl))
  obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp this
  exact Prod.ext (zfNat_injective h₁) (zfNat_injective h₂)

/-- Only finitely many places have points with small numbers. -/
private theorem number_large {c : ℕ × ℕ → ℕ} (hc : Function.Injective c) (m : ℕ) :
    ∀ᶠ k : ℕ in atTop, ∀ a, m < c (k, a) := by
  have hf : {q : ℕ × ℕ | c q ≤ m}.Finite := (Set.finite_le_nat m).preimage hc.injOn
  obtain ⟨K, hK⟩ := (hf.image Prod.fst).bddAbove
  filter_upwards [eventually_gt_atTop K] with k hk a
  by_contra h
  exact hk.not_ge (hK ⟨(k, a), not_lt.mp h, rfl⟩)

/-- **The tower of the graphs of the partial functions.** Each separating set for the family given
by a set `C` without successive ordinals and a relation gives a set which agrees with a given
relation on the differences of the tower along `C`. -/
theorem IsLevelTower.exists_tower (hT : IsLevelTower M P φ B f y) :
    ∃ A ∈ M, (∀ N : Set ZFSet.{u}, ∀ [TransitiveModel N], M ⊆ N → aleph1In N = aleph1In M →
      IsIncOmega1TowerIn N A) ∧
      ∀ N : Set ZFSet.{u}, ∀ [TransitiveModel N], M ⊆ N → ∀ C, C ⊆ aleph1In M →
        (∀ γ ∈ C, ∀ δ ∈ C, γ ∈ δ → ∃ ξ ∈ δ, γ ∈ ξ) → ∀ g ∈ N,
          ∃ h ∈ N, h ⊆ ZFSet.prod (aleph1In M) (ZFSet.prod ZFSet.omega ZFSet.omega) ∧
            ∀ W : Set ZFSet.{u}, ∀ [TransitiveModel W], N ⊆ W → ∀ D ∈ W,
              Splits (aleph1In M) (clubFamily (aleph1In M) C h B f y) D C →
                ∃ U ∈ W, UniformisesTowerIn A C g U := by
  have hω := omega_mem (M := M)
  have hωω := prod_mem hω hω
  have hI := aleph1In_mem (M := M)
  have hpow := powersetIn_mem hω
  have hBM := hT.memB
  have hfM := hT.memf
  have ho := isOrdinal_aleph1In (M := M)
  obtain ⟨e, he, hef, hinj⟩ := hasInjectionIn_omega_prod_omega (M := M)
  obtain ⟨c, hc, hce⟩ := exists_number hef hinj
  obtain ⟨A, hA, hAf, hAs⟩ := exists_selector_of_definable
    (P := fun i S ↦ ∀ n ∈ ZFSet.omega.{u}, n ∈ S ↔ ∃ k ∈ ZFSet.omega.{u}, ∃ a ∈ ZFSet.omega.{u},
      ZFSet.pair i k ∉ B ∧ ZFSet.pair i (ZFSet.pair k a) ∈ f ∧ ZFSet.pair (ZFSet.pair k a) n ∈ e)
    hI hpow (by zfdef) fun i hi ↦ by
      have hiV := trans hI hi
      exact ⟨ZFSet.sep (fun n ↦ ∃ k ∈ ZFSet.omega.{u}, ∃ a ∈ ZFSet.omega.{u}, ZFSet.pair i k ∉ B ∧
        ZFSet.pair i (ZFSet.pair k a) ∈ f ∧ ZFSet.pair (ZFSet.pair k a) n ∈ e) ZFSet.omega,
        (mem_powersetIn hω).mpr ⟨sep_mem_of_definable (by zfdef) hω, ZFSet.sep_subset⟩,
        fun n hn ↦ ZFSet.mem_sep.trans (and_iff_right hn)⟩
  have hAω {i} (hi : i ∈ aleph1In M) : apply A i ⊆ ZFSet.omega :=
    ((mem_powersetIn hω).mp (apply_mem_codomain hAf hi)).2
  have hAi {i} (hi : i ∈ aleph1In M) (n : ℕ) : zfNat n ∈ apply A i ↔ ∃ k a : ℕ,
      ZFSet.pair i (zfNat k) ∉ B ∧ ZFSet.pair i (ZFSet.pair (zfNat k) (zfNat a)) ∈ f ∧
        n = c (k, a) := by
    refine (hAs i hi _ (zfNat_mem_omega n)).trans ⟨?_, ?_⟩
    · rintro ⟨k, hk, a, ha, h₁, h₂, h₃⟩
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
      exact ⟨k, a, h₁, h₂, zfNat_injective ((hce _ _ _).mp h₃)⟩
    · rintro ⟨k, a, h₁, h₂, rfl⟩
      exact ⟨_, zfNat_mem_omega k, _, zfNat_mem_omega a, h₁, h₂, (hce _ _ _).mpr rfl⟩
  -- A statement about almost all places gives one about almost all points of a graph.
  have hev {i} (hi : i ∈ aleph1In M) {Q : ℕ → Prop} (hQ : ∀ᶠ k in atTop, Q k) : ∃ m : ℕ,
      ∀ k a : ℕ, ZFSet.pair i (ZFSet.pair (zfNat k) (zfNat a)) ∈ f → m ≤ c (k, a) → Q k := by
    obtain ⟨K, hK⟩ := eventually_atTop.mp hQ
    choose v _ hv using hT.val i hi
    refine ⟨(Finset.range K).sup (fun k ↦ c (k, v k)) + 1, fun k a ha hm ↦ hK k ?_⟩
    by_contra hk
    obtain rfl := zfNat_injective ((hv k _).mp ha)
    have := Finset.le_sup (f := fun k ↦ c (k, v k)) (Finset.mem_range.mpr (not_le.mp hk))
    omega
  refine ⟨A, hA, fun N _ hMN h1 ↦ ⟨?_, fun i hi ↦ ⟨hAω (h1 ▸ hi), fun n hn ↦ ?_⟩,
    fun i hi j hj hij ↦ ⟨?_, ?_⟩⟩, fun N _ hMN C hCI hCs g hg ↦ ?_⟩
  · refine ⟨fun z hz ↦ ?_, fun i hi ↦ hAf.2 i (h1 ▸ hi)⟩
    obtain ⟨i, hi, S, hS, rfl⟩ := ZFSet.mem_prod.mp (hAf.1 hz)
    obtain ⟨hS, hSω⟩ := (mem_powersetIn hω).mp hS
    exact ZFSet.pair_mem_prod.mpr ⟨h1.symm ▸ hi,
      (mem_powersetIn (hMN hω)).mpr ⟨hMN hS, hSω⟩⟩
  · have hi := h1 ▸ hi
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨K, hK⟩ := eventually_atTop.mp (number_large hc n)
    obtain ⟨k, hk, hkB⟩ := hT.large i hi K
    obtain ⟨a, -, ha⟩ := hT.val i hi k
    exact ⟨_, (hAi hi _).mpr ⟨k, a, hkB, (ha _).mpr rfl, rfl⟩, zfNat_mem_iff.mpr (hK k hk a)⟩
  · have hj := h1 ▸ hj
    have hi := h1 ▸ hi
    obtain ⟨m, hm⟩ := hev hi ((hT.anti j hj i hij).and (hT.agree j hj i hij))
    refine ⟨_, zfNat_mem_omega m, fun n hn hmn ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (hAω hi hn)
    obtain ⟨k, a, hkB, ha, rfl⟩ := (hAi hi n).mp hn
    obtain ⟨h₁, h₂⟩ := hm k a ha (zfNat_mem_iff.mp hmn).le
    obtain ⟨b, -, hb⟩ := hT.val j hj k
    obtain ⟨a', -, ha'⟩ := hT.val i hi k
    have := (ha' _).mp (h₂ hkB _ ((hb _).mpr rfl))
    refine (hAi hj _).mpr ⟨k, a, mt h₁ hkB, (hb _).mpr ?_, rfl⟩
    rw [(ha' _).mp ha, ← this]
  · have hj := h1 ▸ hj
    have hi := h1 ▸ hi
    rintro ⟨m, hm, h⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨K, hK⟩ := eventually_atTop.mp (number_large hc m)
    obtain ⟨k, hk, hkB, hkB'⟩ := hT.gap j hj i hij K
    obtain ⟨a, -, ha⟩ := hT.val j hj k
    obtain ⟨k', a', hk', -, he⟩ := (hAi hi _).mp (h _
      ((hAi hj _).mpr ⟨k, a, hkB', (ha _).mpr rfl, rfl⟩) (zfNat_mem_iff.mpr (hK k hk a)))
    obtain ⟨rfl, -⟩ := Prod.mk.inj (hc he)
    exact hk' hkB
  · have heN := hMN he
    have hIN := hMN hI
    have hωωN := hMN hωω
    let R := fun z ↦ ∃ i ∈ aleph1In M, ∃ q ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega,
      z = ZFSet.pair i q ∧ ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair q n ∈ e ∧ ZFSet.pair i n ∈ g
    refine ⟨ZFSet.sep R (ZFSet.prod (aleph1In M) (ZFSet.prod ZFSet.omega ZFSet.omega)),
      sep_mem_of_definable (by unfold R; zfdef) (hMN (prod_mem hI hωω)), ZFSet.sep_subset,
      fun W _ hNW D hD hs ↦ ?_⟩
    have hR {i} (hi : i ∈ aleph1In M) (k a : ℕ) : ZFSet.pair i (ZFSet.pair (zfNat k) (zfNat a)) ∈
        ZFSet.sep R (ZFSet.prod (aleph1In M) (ZFSet.prod ZFSet.omega ZFSet.omega)) ↔
          ZFSet.pair i (zfNat (c (k, a))) ∈ g := by
      have hq : ZFSet.pair (zfNat.{u} k) (zfNat a) ∈ ZFSet.prod ZFSet.omega ZFSet.omega :=
        ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, zfNat_mem_omega a⟩
      constructor
      · intro h
        obtain ⟨-, i', -, q, -, he, n, -, hn, h⟩ := ZFSet.mem_sep.mp h
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact (hce _ _ _).mp hn ▸ h
      · exact fun h ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hq⟩, i, hi, _, hq, rfl, _,
          zfNat_mem_omega _, (hce _ _ _).mpr rfl, h⟩
    have heW := hNW heN
    refine ⟨ZFSet.sep (fun n ↦ ∃ z ∈ D, ZFSet.pair z n ∈ e) ZFSet.omega,
      sep_mem_of_definable (by zfdef) omega_mem, fun γ hγ δ hδ hγδ hcons ↦ ?_⟩
    obtain ⟨m, hm⟩ := hev (hCI hδ) ((hT.agrees_of_splits hCI hCs hs hγ hδ hγδ hcons).and
      (hT.agree δ (hCI hδ) γ hγδ))
    refine ⟨_, zfNat_mem_omega m, fun n hn hmn hnδ hnγ ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨k, a, hkB, ha, rfl⟩ := (hAi (hCI hδ) n).mp hnδ
    obtain ⟨h₁, h₂⟩ := hm k a ha (zfNat_subset_iff.mp hmn)
    have hk : ZFSet.pair γ (zfNat k) ∈ B := by
      by_contra hk
      exact hnγ ((hAi (hCI hγ) _).mpr ⟨k, a, hk, h₂ hk _ ha, rfl⟩)
    rw [← hR (hCI hγ), ← h₁ hk hkB _ ha]
    refine ZFSet.mem_sep.trans ⟨?_, fun h ↦ ⟨zfNat_mem_omega _, _, h, (hce _ _ _).mpr rfl⟩⟩
    rintro ⟨-, z, hz, hzn⟩
    have hzp := (ZFSet.pair_mem_prod.mp (hef.1 hzn)).1
    have hq : ZFSet.pair (zfNat.{u} k) (zfNat a) ∈ ZFSet.prod ZFSet.omega ZFSet.omega :=
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, zfNat_mem_omega a⟩
    exact hinj z hzp _ hq _ (zfNat_mem_omega _) hzn ((hce _ _ _).mpr rfl) ▸ hz

end TopologyByExample.Forcing.LevelCoding
