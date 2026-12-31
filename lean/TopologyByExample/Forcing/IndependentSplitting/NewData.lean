/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.IndependentSplitting.Cohen
import TopologyByExample.Forcing.RandomSouslin.Unbounded

/-!
# The covering property for new data

Let `H` be a generic filter for the finite partial functions from `ω₁` to `2`, and let `d` be a
pairing function, so that `H` gives a new real for each countable ordinal. If `s` belongs to the
smaller model, and `h γ` consists, for all late `γ`, of the numbers at which the real for `γ`
differs from the value of `s` at `γ`, then the covering property for `h` holds in the extension.
It is essential that the reals for different `γ` are different.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel CccPrecaliber
open TopologyByExample.Forcing (mem_aleph1In_trans)

variable {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N']
  {S O F e h d s r γ δ β : ZFSet.{u}} {H : Set ZFSet.{u}}

/-- One member `δ` of a set covers `β` over `F` if the numbers at `δ` up to the number of `β`
belong either to elements of `F` or to the set given by `h` at `δ`. -/
theorem coversBy_singleton (hβ : β ∈ δ) (hh : ∀ η ∈ δ, idx e δ η ≤ idx e δ β →
    η ∈ F ∨ ZFSet.pair δ (zfNat (idx e δ η)) ∈ h) : CoversBy O e h F {δ} β := by
  intro W _ hβW
  let A := {n | ∃ η ∈ W, η ∈ δ ∧ idx e δ η = n}
  have hA : A.Nonempty := ⟨_, β, hβW, hβ, rfl⟩
  obtain ⟨η, hη, hηδ, hn⟩ := Nat.sInf_mem hA
  have hle {ζ : ZFSet.{u}} (h1 : ζ ∈ W) (h2 : ζ ∈ δ) : idx e δ η ≤ idx e δ ζ :=
    hn.trans_le (Nat.sInf_le ⟨ζ, h1, h2, rfl⟩)
  rcases hh η hηδ (hle hβW hβ) with h1 | h1
  · exact .inl ⟨η, h1, hη⟩
  · exact .inr ⟨δ, ZFSet.mem_singleton.mpr rfl, η, hη, hηδ, h1, fun ζ h2 h3 ↦ hle h2 h3⟩

/-- The set `d` is an injection of the pairs of a countable ordinal and an ordinal up to `ω` into
the countable ordinals. -/
structure IsBlocks (N : Set ZFSet.{u}) [TransitiveModel N] (d : ZFSet.{u}) : Prop where
  mem : d ∈ N
  func : ZFSet.IsFunc (ZFSet.prod (aleph1In N) (insert ZFSet.omega ZFSet.omega)) (aleph1In N) d
  inj : ∀ a ξ b, ZFSet.pair a ξ ∈ d → ZFSet.pair b ξ ∈ d → a = b

/-- The place of the pair `(γ, n)`. -/
noncomputable def place (d γ n : ZFSet.{u}) : ZFSet.{u} := apply d (ZFSet.pair γ n)

/-- The generic function takes the value `i` at `ξ`. -/
def Bit (H : Set ZFSet.{u}) (ξ i : ZFSet.{u}) : Prop := ∃ p ∈ H, ZFSet.pair ξ i ∈ p

namespace IsBlocks

variable {n : ZFSet.{u}}

theorem exists_isBlocks : ∃ d, IsBlocks N d := by
  have hO := aleph1In_mem (M := N)
  have hw := omega_mem (M := N)
  have hw1 : insert ZFSet.omega ZFSet.omega ∈ N := insert_mem hw hw
  have hs : insert ZFSet.omega ZFSet.omega ⊆ aleph1In N :=
    fun x hx ↦ (ZFSet.mem_insert_iff.mp hx).elim (· ▸ omega_mem_aleph1In)
      (omega_subset_aleph1In ·)
  obtain ⟨d, hd, hdf, hdi⟩ := hasInjectionIn_prod_of_bounds hO isCardinalIn_aleph1In
    omega_subset_aleph1In hO hw1 (hasInjectionIn_refl hO) (hasInjectionIn_of_subset hw1 hs)
  refine ⟨d, hd, hdf, fun a ξ b h1 h2 ↦ ?_⟩
  have h3 := ZFSet.pair_mem_prod.mp (hdf.1 h1)
  exact hdi a h3.1 b (ZFSet.pair_mem_prod.mp (hdf.1 h2)).1 ξ h3.2 h1 h2

theorem pair_iff (hd : IsBlocks N d) (hγ : γ ∈ aleph1In N)
    (hn : n ∈ (insert ZFSet.omega ZFSet.omega : ZFSet.{u})) {ξ : ZFSet.{u}} :
    ZFSet.pair (ZFSet.pair γ n) ξ ∈ d ↔ ξ = place d γ n := by
  have hf := isFunction_of_isFunc hd.func
  refine ⟨fun h ↦ (apply_eq_of_mem hf h).symm, fun h ↦ h ▸ pair_apply_mem hf ?_⟩
  exact (dom_eq_of_isFunc hd.func).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hγ, hn⟩

theorem place_mem (hd : IsBlocks N d) (hγ : γ ∈ aleph1In N)
    (hn : n ∈ (insert ZFSet.omega ZFSet.omega : ZFSet.{u})) : place d γ n ∈ aleph1In N :=
  apply_mem_codomain hd.func (ZFSet.pair_mem_prod.mpr ⟨hγ, hn⟩)

theorem place_inj (hd : IsBlocks N d) (hγ : γ ∈ aleph1In N) (hδ : δ ∈ aleph1In N)
    (hn : n ∈ (insert ZFSet.omega ZFSet.omega : ZFSet.{u})) {m : ZFSet.{u}}
    (hm : m ∈ (insert ZFSet.omega ZFSet.omega : ZFSet.{u})) (h : place d γ n = place d δ m) :
    γ = δ ∧ n = m :=
  ZFSet.pair_inj.mp (hd.inj _ _ _ ((hd.pair_iff hγ hn).mpr rfl) ((hd.pair_iff hδ hm).mpr h))

/-- For almost all `δ` a place is below `δ` exactly when its block is. -/
theorem exists_club_iff (hd : IsBlocks N d) : ∃ C ∈ N, IsClubIn N C ∧
    ∀ δ ∈ C, ∀ γ ∈ aleph1In N, ∀ n ∈ (insert ZFSet.omega ZFSet.omega : ZFSet.{u}),
      place d γ n ∈ δ ↔ γ ∈ δ := by
  have hO := aleph1In_mem (M := N)
  have hw := omega_mem (M := N)
  have hw1 : insert ZFSet.omega ZFSet.omega ∈ N := insert_mem hw hw
  have hdN := hd.mem
  have hcnt : IsCountableIn N (insert ZFSet.omega ZFSet.omega) :=
    isCountableIn_of_mem_aleph1In (succ_mem_aleph1 omega_mem_aleph1In)
  obtain ⟨C, hC, hCc, hCm⟩ := exists_club_closed (M := N) (R := fun ξ β ↦
    (∀ γ ∈ aleph1In N, ∀ n ∈ (insert ZFSet.omega ZFSet.omega : ZFSet.{u}),
      ZFSet.pair (ZFSet.pair γ n) ξ ∈ d → γ ∈ β) ∧
    ∀ n ∈ (insert ZFSet.omega ZFSet.omega : ZFSet.{u}), ∀ η ∈ aleph1In N,
      ZFSet.pair (ZFSet.pair ξ n) η ∈ d → η ∈ β) (by tvdef) fun ξ hξ ↦ by
    have hξN := trans hO hξ
    obtain ⟨α, hα, h1⟩ := Forcing.exists_countable_bound hw1 hcnt
      (R := fun n η ↦ ZFSet.pair (ZFSet.pair ξ n) η ∈ d) (by tvdef)
      fun n hn ↦ ⟨_, hd.place_mem hξ hn, (hd.pair_iff hξ hn).mpr rfl⟩
    have h2 : ∀ n ∈ (insert ZFSet.omega ZFSet.omega : ZFSet.{u}), place d ξ n ∈ α :=
      fun n hn ↦ by
        obtain ⟨η, h3, h4⟩ := h1 n hn
        exact (hd.pair_iff hξ hn).mp h4 ▸ h3
    by_cases h : ∃ γ ∈ aleph1In N, ∃ n ∈ (insert ZFSet.omega ZFSet.omega : ZFSet.{u}),
        ZFSet.pair (ZFSet.pair γ n) ξ ∈ d
    · obtain ⟨γ, hγ, n, hn, h⟩ := h
      obtain ⟨β, hβ, hb⟩ := exists_aleph1In_above_finite ((Set.finite_singleton α).insert γ)
        fun x hx ↦ by rcases hx with rfl | rfl <;> assumption
      refine ⟨β, hβ, fun γ' _ n' _ h' ↦ ?_, fun n hn η _ h3 ↦ ?_⟩
      · exact (ZFSet.pair_inj.mp (hd.inj _ _ _ h' h)).1 ▸ hb γ (.inl rfl)
      · exact (hd.pair_iff hξ hn).mp h3 ▸ mem_aleph1In_trans hβ (h2 n hn) (hb α (.inr rfl))
    · refine ⟨α, hα, fun γ hγ n hn h' ↦ (h ⟨γ, hγ, n, hn, h'⟩).elim, fun n hn η _ h3 ↦
        (hd.pair_iff hξ hn).mp h3 ▸ h2 n hn⟩
  refine ⟨C, hC, hCc, fun δ hδ γ hγ n hn ↦ ?_⟩
  have hδ1 := hCc.1 hδ
  constructor
  · intro hp
    obtain ⟨β, hβ, -, β', hβ', h, -⟩ := (hCm δ hδ).2 _ hp
    exact mem_aleph1In_trans hδ1 (h γ hγ n hn ((hd.pair_iff hγ hn).mpr rfl))
      (mem_aleph1In_trans hδ1 hβ' hβ)
  · intro hp
    obtain ⟨β, hβ, -, β', hβ', -, h⟩ := (hCm δ hδ).2 γ hp
    exact mem_aleph1In_trans hδ1 (h n hn _ (hd.place_mem hγ hn) ((hd.pair_iff hγ hn).mpr rfl))
      (mem_aleph1In_trans hδ1 hβ' hβ)

/-- For almost all `γ` the places of `γ` are not below `γ`, and the places of smaller ordinals
are. -/
theorem exists_club (hd : IsBlocks N d) : ∃ C ∈ N, IsClubIn N C ∧
    ∀ δ ∈ C, ∀ n ∈ (insert ZFSet.omega ZFSet.omega : ZFSet.{u}), place d δ n ∉ δ ∧
      ∀ γ ∈ δ, place d γ n ∈ δ := by
  obtain ⟨C, hC, hCc, hc⟩ := hd.exists_club_iff
  exact ⟨C, hC, hCc, fun δ hδ n hn ↦ ⟨(hc δ hδ δ (hCc.1 hδ) n hn).not.mpr (ZFSet.mem_irrefl _),
    fun γ hγ ↦ (hc δ hδ γ (mem_aleph1_trans hγ (hCc.1 hδ)) n hn).mpr hγ⟩⟩

end IsBlocks

/-- A condition takes at most one value at each ordinal. -/
theorem cohen_unique {p ξ i j : ZFSet.{u}} (hp : p ∈ cohen N) (h1 : ZFSet.pair ξ i ∈ p)
    (h2 : ZFSet.pair ξ j ∈ p) : i = j := by
  obtain ⟨-, h3, h4⟩ := mem_cohen.mp hp
  have hi := (ZFSet.pair_mem_prod.mp (h3 h1)).2
  have hj := (ZFSet.pair_mem_prod.mp (h3 h2)).2
  rcases mem_two.mp hi with rfl | rfl <;> rcases mem_two.mp hj with rfl | rfl
  exacts [rfl, (h4 ξ h1 h2).elim, (h4 ξ h2 h1).elim, rfl]

theorem finite_dom_cohen {p : ZFSet.{u}} (hp : p ∈ cohen N) :
    {ξ | ∃ i, ZFSet.pair ξ i ∈ p}.Finite := by
  obtain ⟨h1, h2, -⟩ := mem_cohen.mp hp
  refine ((h1.preimage (f := fun ξ ↦ ZFSet.pair ξ ∅)
    fun a _ b _ h ↦ (ZFSet.pair_inj.mp h).1).union (h1.preimage
      (f := fun ξ ↦ ZFSet.pair ξ {∅}) fun a _ b _ h ↦ (ZFSet.pair_inj.mp h).1)).subset ?_
  rintro ξ ⟨i, h⟩
  rcases mem_two.mp (ZFSet.pair_mem_prod.mp (h2 h)).2 with rfl | rfl
  exacts [.inl h, .inr h]

/-- The generic function has at most one value at each ordinal. -/
theorem Bit.unique (hX : IsGenExt N N' (cohen N) (cohenLe N) H) {ξ i j : ZFSet.{u}}
    (h1 : Bit H ξ i) (h2 : Bit H ξ j) : i = j := by
  obtain ⟨p, hp, h1⟩ := h1
  obtain ⟨q, hq, h2⟩ := h2
  obtain ⟨r, hr, h3, h4⟩ := hX.directed p hp q hq
  exact cohen_unique (hX.subset r hr) ((pair_mem_cohenLe.mp h3).2.2 h1)
    ((pair_mem_cohenLe.mp h4).2.2 h2)

/-- A condition can be extended by a constant value on a finite set outside its domain. -/
theorem exists_cohen_extend {p i : ZFSet.{u}} (hp : p ∈ cohen N) (hi : i ∈ two)
    {A : Set ZFSet.{u}} (hA : A.Finite) (hA1 : ∀ ξ ∈ A, ξ ∈ aleph1In N)
    (hAp : ∀ ξ ∈ A, ∀ j, ZFSet.pair ξ j ∉ p) :
    ∃ q ∈ cohen N, p ⊆ q ∧ ∀ ξ ∈ A, ZFSet.pair ξ i ∈ q := by
  obtain ⟨a, ha, ham⟩ := exists_mem_finSubsetsIn (prod_two_mem (N := N)) (hA.image (ZFSet.pair · i))
    fun z hz ↦ by
      obtain ⟨ξ, hξ, rfl⟩ := hz
      exact ZFSet.pair_mem_prod.mpr ⟨hA1 ξ hξ, hi⟩
  have ham' {ξ j : ZFSet.{u}} : ZFSet.pair ξ j ∈ a ↔ ξ ∈ A ∧ j = i := by
    refine (ham _).trans ⟨fun ⟨η, hη, h⟩ ↦ ?_, fun ⟨h1, h2⟩ ↦ ⟨ξ, h1, h2 ▸ rfl⟩⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    exact ⟨hη, rfl⟩
  have hac : a ∈ cohen N := mem_cohen.mpr ⟨finite_of_mem_finSubsetsIn prod_two_mem ha,
    subset_of_mem_finSubsetsIn prod_two_mem ha, fun ξ h1 h2 ↦
      zero_ne_one ((ham'.mp h1).2.trans (ham'.mp h2).2.symm)⟩
  exact ⟨p ∪ a, union_mem_cohen hp hac fun ξ i _ j _ h1 h2 ↦ (hAp ξ (ham'.mp h2).1 i h1).elim,
    fun z hz ↦ ZFSet.mem_union.mpr (.inl hz), fun ξ hξ ↦
      ZFSet.mem_union.mpr (.inr (ham'.mpr ⟨hξ, rfl⟩))⟩

/-- The covering property holds for the data given by the new reals along a set `s` of the smaller
model. -/
theorem IsGenExt.cohen_new (hX : IsGenExt N N' (cohen N) (cohenLe N) H)
    (hH : ∃ G ∈ N', ∀ p, p ∈ G ↔ p ∈ H) (hi : IsIndexing (aleph1In N) e) (he : e ∈ N)
    (hd : IsBlocks N d) (hs : s ∈ N) {γ₀ : ZFSet.{u}} (hγ₀ : γ₀ ∈ aleph1In N)
    (hdata : ∀ δ ∈ aleph1In N, γ₀ ∈ δ → ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair δ n ∈ h ↔
      ¬(Bit H (place d δ n) {∅} ↔ δ ∈ s)) : StationaryCoveringIn N' e h := by
  intro S hS hSs
  have hO := aleph1In_mem (M := N)
  have hw := omega_mem (M := N)
  have hdN := hd.mem
  have h1 := hX.aleph1_eq
  have hγ₀N := trans hO hγ₀
  have hP := cohen_mem (N := N)
  have h0N := empty_mem N
  have h1N := one_mem N
  have h2N := two_mem N
  have hwm {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) :
      n ∈ (insert ZFSet.omega ZFSet.omega : ZFSet.{u}) := ZFSet.mem_insert_of_mem _ hn
  obtain ⟨Y, hY, hT⟩ := hX.exists_table hS
  have hYN := hX.subset_model hY
  obtain ⟨C, hC, hCc, hCm⟩ := hd.exists_club
  obtain ⟨r, hr, hs4⟩ := hX.exists_root hH (Φ := fun p γ ↦ ZFSet.pair p γ ∈ Y) (by tvdef) hS hSs
    fun γ hγ ↦ (hT.mem_iff γ (h1 ▸ hSs.1 hγ)).mp hγ
  have hrP := hX.subset r hr
  have hconeN : cone (cohen N) (cohenLe N) r ∈ N := (hX.below hr).P_mem
  have hσ := (hasSupports_cohen hrP).mem
  -- press down the predecessors whose places are used
  obtain ⟨F, hF, hs5⟩ := ((hs4.inter_club hC hCc).above hγ₀).press_finite
    (R := fun F γ ↦ ∃ p ∈ cone (cohen N) (cohenLe N) r, ZFSet.pair p γ ∈ Y ∧
      (∀ η ∈ γ, ZFSet.pair p η ∉ cohenSupp N r) ∧ ∀ η ∈ γ, ∀ n ∈ ZFSet.omega.{u},
        ZFSet.pair (ZFSet.pair γ η) n ∈ e → ∀ ξ ∈ aleph1In N, ZFSet.pair (ZFSet.pair γ n) ξ ∈ d →
          ∀ i ∈ two, ZFSet.pair ξ i ∈ p → η ∈ F)
    (sep_mem_of_definable (by tvdef) (inter_mem (sep_mem_of_definable (by tvdef) hO) hC))
    (by tvdef) fun γ hγ ↦ by
      obtain ⟨hγ1, p, hp, h2, h3⟩ := ZFSet.mem_sep.mp (ZFSet.mem_inter.mp
        (ZFSet.mem_sep.mp hγ).1).1
      have hpP := (ZFSet.mem_sep.mp hp).1
      have hfin : {η | η ∈ γ ∧ ∃ i, ZFSet.pair (place d γ (zfNat (idx e γ η))) i ∈ p}.Finite := by
        refine Set.Finite.of_finite_image (f := fun η ↦ place d γ (zfNat (idx e γ η)))
          ((finite_dom_cohen hpP).subset ?_) fun a ha b hb hab ↦ ?_
        · rintro _ ⟨η, ⟨-, h⟩, rfl⟩
          exact h
        · exact hi.idx_injective hγ1 ha.1 hb.1 (zfNat_injective (hd.place_inj hγ1 hγ1
            (hwm (zfNat_mem_omega _)) (hwm (zfNat_mem_omega _)) hab).2)
      obtain ⟨F, hF, hFm⟩ := exists_mem_finSubsetsIn hO hfin fun η hη ↦ mem_aleph1_trans hη.1 hγ1
      refine ⟨F, hF, fun η hη ↦ ((hFm η).mp hη).1, p, hp, h2, h3,
        fun η hη n hn h4 ξ _ h5 i _ h6 ↦ (hFm η).mpr ⟨hη, i, ?_⟩⟩
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
      rw [(hi.pair_mem_iff hγ1 hη).mp h4]
      rwa [(hd.pair_iff hγ1 (hwm hn)).mp h5] at h6
  have hFN := mem_of_mem_finSubsetsIn hO hF
  refine ⟨F, h1.symm ▸ fin_up hX.subset_model hO hF, (works_iff (h1.symm ▸ hi)).mp
    (hX.works_of_dense hi (Φ := fun q β ↦ ∃ δ ∈ aleph1In N, β ∈ δ ∧ γ₀ ∈ δ ∧ ZFSet.pair q δ ∈ Y ∧
      ∀ η ∈ δ, ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair δ η) n ∈ e →
        (∀ m ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair δ β) m ∈ e → m ∉ n) → η ∈ F ∨
          ∀ ξ ∈ aleph1In N, ZFSet.pair (ZFSet.pair δ n) ξ ∈ d →
            (δ ∈ s ∧ ZFSet.pair ξ ∅ ∈ q) ∨ (δ ∉ s ∧ ZFSet.pair ξ {∅} ∈ q))
      (by tvdef) hr (fun β hβ q hq hqr ↦ ?_) fun β hβ q hq hΦ ↦ ?_)⟩
  · have hrq := (pair_mem_cohenLe.mp hqr).2.2
    obtain ⟨α, hα, hαb⟩ :=
      exists_aleph1In_above_finite ((finite_dom_cohen hq).insert β) fun x hx ↦ by
      rcases hx with rfl | ⟨i, hx⟩
      exacts [hβ, (ZFSet.pair_mem_prod.mp ((mem_cohen.mp hq).2.1 hx)).1]
    obtain ⟨γ, hγ, hαγ⟩ := hs5.2 _ (isClubIn_above hα).1 (isClubIn_above hα).2
    have hαγ := (ZFSet.mem_sep.mp hαγ).2
    have hγ1 := hs5.1 hγ
    have hbγ {x : ZFSet.{u}} (hx : x ∈ insert β {ξ | ∃ i, ZFSet.pair ξ i ∈ q}) : x ∈ γ :=
      mem_aleph1In_trans hγ1 (hαb x hx) hαγ
    obtain ⟨hγ', p, hp, hpY, hps, hpF⟩ := ZFSet.mem_sep.mp hγ
    obtain ⟨hγ', hγ₀γ⟩ := ZFSet.mem_sep.mp hγ'
    have hγC := (ZFSet.mem_inter.mp hγ').2
    obtain ⟨hpP, hrp⟩ := (mem_cone_cohen hrP).mp hp
    have hu : p ∪ q ∈ cohen N := union_mem_cohen hpP hq fun ξ i hi j hj h2 h3 ↦ by
      have hξ := hbγ (.inr ⟨j, h3⟩)
      have h4 : ZFSet.pair ξ i ∈ r := by
        by_contra h4
        exact hps ξ hξ (mem_cohenSupp.mpr ⟨hpP, mem_aleph1_trans hξ hγ1, i, hi, h2, h4⟩)
      exact cohen_unique hq (hrq h4) h3
    obtain ⟨v, hv, hv0, hv1⟩ : ∃ v ∈ two, (γ ∈ s → v = ∅) ∧ (γ ∉ s → v = {∅}) := by
      by_cases h : γ ∈ s
      · exact ⟨∅, mem_two.mpr (.inl rfl), fun _ ↦ rfl, fun h' ↦ (h' h).elim⟩
      · exact ⟨{∅}, mem_two.mpr (.inr rfl), fun h' ↦ (h h').elim, fun _ ↦ rfl⟩
    let A := {ξ | (∀ j, ZFSet.pair ξ j ∉ p) ∧ ∃ η, (η ∈ γ ∧ idx e γ η < idx e γ β + 1) ∧
      place d γ (zfNat (idx e γ η)) = ξ}
    obtain ⟨q', hq', h2, h3⟩ := exists_cohen_extend hu hv (A := A)
      (((hi.finite_lt hγ1 _).image fun η ↦ place d γ (zfNat (idx e γ η))).subset
        fun ξ hξ ↦ hξ.2) (fun ξ ⟨_, η, _, h⟩ ↦ h ▸ hd.place_mem hγ1 (hwm (zfNat_mem_omega _)))
      fun ξ ⟨h4, η, _, h⟩ j hj ↦ by
        rcases ZFSet.mem_union.mp hj with hj | hj
        · exact h4 j hj
        · exact (hCm γ hγC _ (hwm (zfNat_mem_omega _))).1 (h ▸ hbγ (.inr ⟨j, hj⟩))
    have hpq' : p ⊆ q' := fun z hz ↦ h2 (ZFSet.mem_union.mpr (.inl hz))
    refine ⟨q', hq', pair_mem_cohenLe.mpr ⟨hq', hq, fun z hz ↦
      h2 (ZFSet.mem_union.mpr (.inr hz))⟩, γ, hγ1, hbγ (.inl rfl), hγ₀γ,
      hT.mono p hpP q' hq' γ (pair_mem_cohenLe.mpr ⟨hq', hpP, hpq'⟩) hpY,
      fun η hη n hn h4 h5 ↦ ?_⟩
    by_cases h6 : ∃ i, ZFSet.pair (place d γ n) i ∈ p
    · obtain ⟨i, h6⟩ := h6
      exact .inl (hpF η hη n hn h4 _ (hd.place_mem hγ1 (hwm hn))
        ((hd.pair_iff hγ1 (hwm hn)).mpr rfl) i
          (ZFSet.pair_mem_prod.mp ((mem_cohen.mp hpP).2.1 h6)).2 h6)
    · refine .inr fun ξ _ h7 ↦ ?_
      obtain rfl := (hd.pair_iff hγ1 (hwm hn)).mp h7
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
      have hk := (hi.pair_mem_iff hγ1 hη).mp h4
      have h8 := h5 _ (zfNat_mem_omega _) ((hi.pair_mem_iff hγ1 (hbγ (.inl rfl))).mpr rfl)
      have h9 := h3 (place d γ (zfNat k)) ⟨fun j hj ↦ h6 ⟨j, hj⟩, η, ⟨hη, by
        have := mt zfNat_mem_iff.mpr h8
        lia⟩, by rw [hk]⟩
      by_cases h : γ ∈ s
      · exact .inl ⟨h, hv0 h ▸ h9⟩
      · exact .inr ⟨h, hv1 h ▸ h9⟩
  · obtain ⟨δ, hδ, hβδ, hγ₀δ, hqY, hΦ⟩ := hΦ
    refine ⟨{δ}, singleton_mem_finSubsetsIn hO hδ, fun x hx ↦ ZFSet.mem_singleton.mp hx ▸
      (hT.mem_iff δ hδ).mpr ⟨q, hq, hqY⟩, coversBy_singleton hβδ fun η hη hle ↦ ?_⟩
    have hn := zfNat_mem_omega (idx e δ η)
    refine (hΦ η hη _ hn ((hi.pair_mem_iff hδ hη).mpr rfl) fun m hm hmβ hlt ↦ ?_).imp_right
      fun h2 ↦ (hdata δ hδ hγ₀δ _ hn).mpr ?_
    · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
      obtain rfl := (hi.pair_mem_iff hδ hβδ).mp hmβ
      exact hle.not_gt (zfNat_mem_iff.mp hlt)
    · rcases h2 _ (hd.place_mem hδ (hwm hn)) ((hd.pair_iff hδ (hwm hn)).mpr rfl) with
        ⟨h3, h4⟩ | ⟨h3, h4⟩
      · exact fun h5 ↦ zero_ne_one (Bit.unique hX ⟨q, hq, h4⟩ (h5.mpr h3))
      · exact fun h5 ↦ h3 (h5.mp ⟨q, hq, h4⟩)

end TopologyByExample.IndependentSplitting
