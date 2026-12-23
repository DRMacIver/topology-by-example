/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TowerAutomorphisms.Normal
public import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.Examples.NSVGammaNDefs
import TopologyByExample.Forcing.Examples.OCADefs
import TopologyByExample.Forcing.FSRandom.Spec
import TopologyByExample.Forcing.IndependentSplitting.Stationary
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.Sacks.Tree

/-!
# A coding of the conditions of tower forcings

Under the continuum hypothesis there is a coding of stems and finite sets of promises by countable
ordinals, for all stages below `ω₂`, in which every countable name of a set of natural numbers
occurs in a promise.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tower

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- Every countable name for a set of natural numbers of a stage occurs in a promise. -/
@[expose] def Code.Full (D : Code.{u}) (N : Set ZFSet.{u}) [TransitiveModel N] : Prop :=
  ∀ ζ ∈ aleph2In N, ∀ ν ∈ cntSubsetsIn N (ZFSet.prod ZFSet.omega (fsDomain N (insert ζ ζ))),
    {ZFSet.pair ζ ν} ∈ D.X

/-- The countable names for sets of natural numbers. -/
private noncomputable def names (N : Set ZFSet.{u}) [TransitiveModel N] : ZFSet.{u} :=
  cntSubsetsIn N (ZFSet.prod ZFSet.omega (fsDomain N (aleph2In N)))

/-- The members of `ν` are pairs of a number and a condition with domain in `ζ + 1`. -/
private def At (N : Set ZFSet.{u}) [TransitiveModel N] (ζ ν : ZFSet.{u}) : Prop :=
  ∀ y ∈ ν, ∃ i ∈ ZFSet.omega.{u}, ∃ t ∈ fsDomain N (aleph2In N), y = ZFSet.pair i t ∧
    ∀ z ∈ t, ∃ β ∈ insert ζ ζ, ∃ a ∈ aleph1In N, z = ZFSet.pair β a

/-- The promises. -/
private noncomputable def promises (N : Set ZFSet.{u}) [TransitiveModel N] : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ∃ ζ ∈ aleph2In N, ∃ ν ∈ names N, x = ZFSet.pair ζ ν ∧ At N ζ ν)
    (ZFSet.prod (aleph2In N) (names N))

/-- The set `s` is the graph of a stem. -/
private def Graph (s : ZFSet.{u}) : Prop :=
  ∃ k ∈ ZFSet.omega.{u},
    ((∀ i ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u}, ZFSet.pair i j ∈ s → i ∈ k ∧ j ∈ k) ∧
      ∀ i ∈ k, ∃ j ∈ k, ZFSet.pair i j ∈ s) ∧
    (∀ i ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u}, ∀ j' ∈ ZFSet.omega.{u},
      ZFSet.pair i j ∈ s → ZFSet.pair i j' ∈ s → j = j') ∧
    ∀ i ∈ ZFSet.omega.{u}, ∀ i' ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u},
      ZFSet.pair i j ∈ s → ZFSet.pair i' j ∈ s → i = i'

/-- The graphs of stems. -/
private noncomputable def stems (N : Set ZFSet.{u}) [TransitiveModel N] : ZFSet.{u} :=
  ZFSet.sep Graph (nsvFinSubsetsIn N (ZFSet.prod ZFSet.omega ZFSet.omega))

/-- The pair `y` is a condition of the stage `β`. -/
private def Pre (N : Set ZFSet.{u}) [TransitiveModel N] (β y : ZFSet.{u}) : Prop :=
  ∃ s ∈ stems N, ∃ L ∈ nsvFinSubsetsIn N (promises N), y = ZFSet.pair s L ∧
    ∀ x ∈ L, ∃ ζ ∈ β, ∃ ν ∈ names N, x = ZFSet.pair ζ ν

private theorem names_mem : names N ∈ N :=
  cntSubsetsIn_mem (prod_mem omega_mem (fsDomain_mem aleph2In_mem))

private theorem definable_at : Definable2 N (At N) := by
  have h1 := aleph1In_mem (M := N)
  have hD := fsDomain_mem (aleph2In_mem (M := N))
  unfold At
  zfdef

private theorem promises_mem : promises N ∈ N := by
  have h2 := aleph2In_mem (M := N)
  have hn := names_mem (N := N)
  have hA := definable_at (N := N)
  exact sep_mem_of_definable (by zfdef [hA]) (prod_mem h2 hn)

private theorem stems_mem : stems N ∈ N := by
  have hG : Definable1 N Graph := by unfold Graph; zfdef
  exact sep_mem_of_definable hG (nsvFinSubsetsIn_mem (prod_mem omega_mem omega_mem))

private theorem pair_mem_promises {ζ ν : ZFSet.{u}} : ZFSet.pair ζ ν ∈ promises N ↔
    ζ ∈ aleph2In N ∧ ν ∈ names N ∧ At N ζ ν := by
  refine ZFSet.mem_sep.trans ⟨?_, fun ⟨h1, h2, h3⟩ ↦
    ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, ζ, h1, ν, h2, rfl, h3⟩⟩
  rintro ⟨-, ζ', h1, ν', h2, he, h3⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨h1, h2, h3⟩

private theorem mem_promises {x : ZFSet.{u}} (hx : x ∈ promises N) :
    ∃ ζ ∈ aleph2In N, ∃ ν ∈ names N, x = ZFSet.pair ζ ν ∧ At N ζ ν :=
  (ZFSet.mem_sep.mp hx).2

/-- The conditions named in a promise of level `ζ` belong to the iteration of length `ζ + 1`. -/
private theorem At.mem {ζ ν i t : ZFSet.{u}} (h : At N ζ ν) (hζ : ζ ∈ aleph2In N)
    (hx : ZFSet.pair i t ∈ ν) : i ∈ ZFSet.omega ∧ t ∈ fsDomain N (insert ζ ζ) := by
  obtain ⟨i', hi, t', ht, he, hs⟩ := h _ hx
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  have hζN := trans aleph2In_mem hζ
  have h1 := (mem_fsDomain aleph2In_mem).mp ht
  refine ⟨hi, (mem_fsDomain (insert_mem hζN hζN)).mpr ⟨h1.1, fun z hz ↦ ?_, h1.2.2⟩⟩
  obtain ⟨β, hβ, a, ha, rfl⟩ := hs z hz
  exact ZFSet.pair_mem_prod.mpr ⟨hβ, ha⟩

/-- Under the continuum hypothesis each stage has at most `ω₁` conditions. -/
private theorem pre_inj (hCH : CHIn N) {β : ZFSet.{u}} (hβ : β ∈ aleph2In N) :
    HasInjectionIn N
      (ZFSet.sep (Pre N β) (ZFSet.prod (stems N) (nsvFinSubsetsIn N (promises N))))
      (aleph1In N) := by
  have h1 := aleph1In_mem (M := N)
  have h2 := aleph2In_mem (M := N)
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hc := isCardinalIn_aleph1In (M := N)
  have hω1 : ZFSet.omega.{u} ⊆ aleph1In N := omega_subset_alephNatIn 1
  have hβN := trans h2 hβ
  have hD := fsDomain_mem (M := N) hβN
  have hP := prod_mem hω hD
  have hPi := oca_ch_cntSubsets_inj hCH hP (hasInjectionIn_prod_of_bounds h1 hc hω1 hω hD
    (hasInjectionIn_of_subset hω hω1) (hasInjectionIn_fsDomain_aleph1 hβ))
  have hC := cntSubsetsIn_mem hP
  have hQ := prod_mem hβN hC
  have hQi := hasInjectionIn_prod_of_bounds h1 hc hω1 hβN hC
    (hasInjectionIn_of_mem_cardSuccIn h1 hβ) hPi
  have hF := nsvFinSubsetsIn_mem hQ
  have hωω := prod_mem hω hω
  have hS := nsvFinSubsetsIn_mem hωω
  have hSi := hasInjectionIn_nsvFinSubsetsIn hωω h1 hc hω1 (hasInjectionIn_prod_of_bounds h1 hc hω1
    hω hω (hasInjectionIn_of_subset hω hω1) (hasInjectionIn_of_subset hω hω1))
  have hYd : Definable1 N (Pre N β) := by
    have hs := stems_mem (N := N)
    have hX := nsvFinSubsetsIn_mem (promises_mem (N := N))
    have hn := names_mem (N := N)
    unfold Pre
    zfdef
  have hY := sep_mem_of_definable hYd
    (prod_mem stems_mem (nsvFinSubsetsIn_mem (promises_mem (N := N))))
  refine hasInjectionIn_trans hY (prod_mem hS hF) h1 (hasInjectionIn_of_subset hY fun y hy ↦ ?_)
    (hasInjectionIn_prod_of_bounds h1 hc hω1 hS hF hSi
      (hasInjectionIn_nsvFinSubsetsIn hQ h1 hc hω1 hQi))
  obtain ⟨s, hs, L, hL, rfl, hl⟩ := (ZFSet.mem_sep.mp hy).2
  have hL := (mem_nsvFinSubsetsIn promises_mem).mp hL
  refine ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_sep.mp hs).1, (mem_nsvFinSubsetsIn hQ).mpr
    ⟨hL.1, fun x hx ↦ ?_, hL.2.2⟩⟩
  obtain ⟨ζ, hζ, ν, hν, rfl⟩ := hl x hx
  obtain ⟨hζ2, -, ha⟩ := pair_mem_promises.mp (hL.2.1 hx)
  have hν' := (mem_cntSubsetsIn (prod_mem hω (fsDomain_mem h2))).mp hν
  refine ZFSet.pair_mem_prod.mpr ⟨hζ, (mem_cntSubsetsIn hP).mpr ⟨hν'.1, fun y hy ↦ ?_, hν'.2.2⟩⟩
  obtain ⟨i, -, t, -, rfl, -⟩ := ha y hy
  obtain ⟨hi, ht⟩ := ha.mem hζ2 hy
  have hζN := trans h2 hζ2
  have ht := (mem_fsDomain (insert_mem hζN hζN)).mp ht
  refine ZFSet.pair_mem_prod.mpr ⟨hi, (mem_fsDomain hβN).mpr ⟨ht.1, fun z hz ↦ ?_, ht.2.2⟩⟩
  obtain ⟨γ, hγ, a, ha, rfl⟩ := ZFSet.mem_prod.mp (ht.2.1 hz)
  refine ZFSet.pair_mem_prod.mpr ⟨?_, ha⟩
  rcases ZFSet.mem_insert_iff.mp hγ with rfl | hγ
  exacts [hζ, (isOrdinal_aleph2In.mem hβ).isTransitive _ hζ hγ]

/-- The set of numbers `(i, j)` in the graph `s`. -/
private def rel (s : ZFSet.{u}) (i j : ℕ) : Prop := ZFSet.pair (zfNat i) (zfNat j) ∈ s

private theorem Graph.isStem {s : ZFSet.{u}} (h : Graph s) : ∃ k, IsStem k (rel s) := by
  obtain ⟨k, hk, ⟨h1, h2⟩, h3, h4⟩ := h
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  have hω := zfNat_mem_omega.{u}
  refine ⟨k, ⟨⟨fun h h' ↦ ?_, fun h h' ↦ ?_⟩, fun h ↦ ?_, fun i hi ↦ ?_⟩⟩
  · exact zfNat_injective (h3 _ (hω _) _ (hω _) _ (hω _) h h')
  · exact zfNat_injective (h4 _ (hω _) _ (hω _) _ (hω _) h h')
  · have := h1 _ (zfNat_mem_omega _) _ (zfNat_mem_omega _) h
    exact ⟨zfNat_mem_iff.mp this.1, zfNat_mem_iff.mp this.2⟩
  · obtain ⟨j, hj, h⟩ := h2 _ (zfNat_mem_iff.mpr hi)
    obtain ⟨j, hj', rfl⟩ := mem_zfNat_nat_iff.mp hj
    exact ⟨j, hj', h⟩

private theorem exists_graph {k : ℕ} {f : ℕ → ℕ → Prop} (h : IsStem k f) :
    ∃ s ∈ stems N, rel s = f := by
  have hωω : ZFSet.prod ZFSet.omega ZFSet.omega ∈ N := prod_mem omega_mem omega_mem
  let g (x : ℕ × ℕ) : ZFSet.{u} := ZFSet.pair (zfNat x.1) (zfNat x.2)
  have hfin := h.finite.image g
  obtain ⟨s, hs, he⟩ := CccPrecaliber.exists_finite_mem hωω hfin.toFinset fun x hx ↦ by
    obtain ⟨y, -, rfl⟩ := hfin.mem_toFinset.mp hx
    exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩
  have hr (i j : ℕ) : ZFSet.pair (zfNat i) (zfNat j) ∈ s ↔ f i j := by
    rw [he, hfin.mem_toFinset]
    refine ⟨fun ⟨y, hy, h⟩ ↦ ?_, fun h ↦ ⟨(i, j), h, rfl⟩⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp h
    rw [← zfNat_injective h1, ← zfNat_injective h2]
    exact hy
  refine ⟨s, ZFSet.mem_sep.mpr ⟨?_, zfNat k, zfNat_mem_omega k, ⟨?_, ?_⟩, ?_, ?_⟩,
    funext fun i ↦ funext fun j ↦ propext (hr i j)⟩
  · have := (mem_b3FinSubsetsIn hωω).mp hs
    exact (mem_nsvFinSubsetsIn hωω).mpr this
  · intro i hi j hj hij
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    have := h.lt ((hr i j).mp hij)
    exact ⟨zfNat_mem_iff.mpr this.1, zfNat_mem_iff.mpr this.2⟩
  · intro i hi
    obtain ⟨i, hi', rfl⟩ := mem_zfNat_nat_iff.mp hi
    obtain ⟨j, hj, hij⟩ := h.cut i hi'
    exact ⟨_, zfNat_mem_iff.mpr hj, (hr i j).mpr hij⟩
  · intro i hi j hj j' hj' h1 h2
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    obtain ⟨j', rfl⟩ := mem_omega_iff.mp hj'
    rw [h.func ((hr _ _).mp h1) ((hr _ _).mp h2)]
  · intro i hi i' hi' j hj h1 h2
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨i', rfl⟩ := mem_omega_iff.mp hi'
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    rw [h.inj ((hr _ _).mp h1) ((hr _ _).mp h2)]

/-- A set with a member `y₀` and at most `ω₁` members is the image of a function on `ω₁` with
value `y₀` at `∅`. -/
private theorem exists_enum {Y Z y₀ : ZFSet.{u}} (hY : Y ∈ N) (hYZ : Y ⊆ Z) (hy₀ : y₀ ∈ Y)
    (h : HasInjectionIn N Y (aleph1In N)) :
    ∃ e ∈ N, ZFSet.IsFunc (aleph1In N) Z e ∧ ZFSet.pair ∅ y₀ ∈ e ∧
      (∀ a y, ZFSet.pair a y ∈ e → y ∈ Y) ∧ ∀ y ∈ Y, ∃ a ∈ aleph1In N, ZFSet.pair a y ∈ e := by
  have h1 := aleph1In_mem (M := N)
  have hyN := trans hY hy₀
  obtain ⟨g, hg, hgf, hgi⟩ := h
  let R (a y : ZFSet.{u}) : Prop := (∃ b ∈ aleph1In N, ZFSet.pair y b ∈ g ∧ a = insert b b) ∨
    y = y₀ ∧ ∀ y' ∈ Y, ∀ b ∈ aleph1In N, ZFSet.pair y' b ∈ g → a ≠ insert b b
  have hR : Definable2 N R := by
    simp only [R, ne_eq]
    zfdef
  have he (a y) : ZFSet.pair a y ∈ ZFSet.pairSep R (aleph1In N) Y ↔
      a ∈ aleph1In N ∧ y ∈ Y ∧ R a y := by
    rw [ZFSet.mem_pairSep]
    exact ⟨fun ⟨a', ha, b, hb, he, h⟩ ↦ by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨ha, hb, h⟩, fun ⟨ha, hb, h⟩ ↦ ⟨_, ha, _, hb, rfl, h⟩⟩
  have hinj {b b' : ZFSet.{u}} (hb : b ∈ aleph1In N) (hb' : b' ∈ aleph1In N)
      (h : insert b b = insert b' b') : b = b' := by
    by_contra hne
    have h2 := (ZFSet.mem_insert_iff.mp (h ▸ ZFSet.mem_insert b b)).resolve_left hne
    have h3 := (ZFSet.mem_insert_iff.mp (h.symm ▸ ZFSet.mem_insert b' b')).resolve_left
      (Ne.symm hne)
    exact ZFSet.mem_asymm h2 h3
  refine ⟨_, pairSep_mem hR h1 hY, ⟨fun x hx ↦ ?_, fun a ha ↦ ?_⟩, ?_,
    fun a y h ↦ ((he a y).mp h).2.1, fun y hy ↦ ?_⟩
  · obtain ⟨a, ha, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hx
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hYZ hy⟩
  · by_cases h : ∃ y ∈ Y, ∃ b ∈ aleph1In N, ZFSet.pair y b ∈ g ∧ a = insert b b
    · obtain ⟨y, hy, b, hb, hyb, hab⟩ := h
      refine ⟨y, (he a y).mpr ⟨ha, hy, .inl ⟨b, hb, hyb, hab⟩⟩, fun y' hy' ↦ ?_⟩
      obtain ⟨-, hy', ⟨b', hb', hyb', hab'⟩ | ⟨-, h⟩⟩ := (he a y').mp hy'
      · obtain rfl := hinj hb hb' (hab.symm.trans hab')
        exact hgi _ hy' _ hy _ hb' hyb' hyb
      · exact (h y hy b hb hyb hab).elim
    · push Not at h
      refine ⟨y₀, (he a y₀).mpr ⟨ha, hy₀, .inr ⟨rfl, h⟩⟩, fun y' hy' ↦ ?_⟩
      obtain ⟨-, hy', ⟨b', hb', hyb', hab'⟩ | ⟨h, -⟩⟩ := (he a y').mp hy'
      · exact (h y' hy' b' hb' hyb' hab').elim
      · exact h
  · refine (he _ _).mpr ⟨omega_subset_alephNatIn 1 ZFSet.omega_zero, hy₀, .inr ⟨rfl, ?_⟩⟩
    exact fun y' _ b _ _ h ↦ ZFSet.notMem_empty b (h.symm ▸ ZFSet.mem_insert b b)
  · obtain ⟨b, hb, -⟩ := hgf.2 y hy
    have hb1 := (ZFSet.pair_mem_prod.mp (hgf.1 hb)).2
    exact ⟨_, IndependentSplitting.succ_mem_aleph1 hb1,
      (he _ _).mpr ⟨IndependentSplitting.succ_mem_aleph1 hb1, hy, .inl ⟨b, hb1, hb, rfl⟩⟩⟩

/-- **The coding of the conditions.** Under the continuum hypothesis there is a coding with the
properties needed for the iteration, in which every countable name occurs. -/
theorem exists_code (hCH : CHIn N) : ∃ D : Code.{u}, D.Ok N ∧ D.Full N := by
  have h1 := aleph1In_mem (M := N)
  have h2 := aleph2In_mem (M := N)
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hωω := prod_mem hω hω
  have hS := stems_mem (N := N)
  have hP := promises_mem (N := N)
  have hn := names_mem (N := N)
  let X := nsvFinSubsetsIn N (promises N)
  have hX : X ∈ N := nsvFinSubsetsIn_mem hP
  let Y := ZFSet.prod (stems N) X
  have hY : Y ∈ N := prod_mem hS hX
  have hPre : Definable2 N (Pre N) := by
    change Definable2 N fun β y ↦ ∃ s ∈ stems N, ∃ L ∈ X, y = ZFSet.pair s L ∧
      ∀ x ∈ L, ∃ ζ ∈ β, ∃ ν ∈ names N, x = ZFSet.pair ζ ν
    zfdef
  have h0X : (∅ : ZFSet.{u}) ∈ X := (mem_nsvFinSubsetsIn hP).mpr
    ⟨empty_mem N, ZFSet.empty_subset _, isFiniteIn_empty⟩
  obtain ⟨s₀, hs₀, hr₀⟩ := exists_graph (N := N) (isStem_zero (f := fun _ _ ↦ False) fun _ _ h ↦ h)
  let P (β e : ZFSet.{u}) : Prop := ZFSet.IsFunc (aleph1In N) Y e ∧
    ZFSet.pair ∅ (ZFSet.pair s₀ ∅) ∈ e ∧
    (∀ a ∈ aleph1In N, ∀ y ∈ Y, ZFSet.pair a y ∈ e → Pre N β y) ∧
    ∀ y ∈ Y, Pre N β y → ∃ a ∈ aleph1In N, ZFSet.pair a y ∈ e
  have hs₀N := trans hS hs₀
  have hPd : Definable2 N P := by zfdef [hPre]
  obtain ⟨F, hF, hFf, hFP⟩ := exists_selector_of_definable h2 (funsIn_mem h1 hY) hPd fun β hβ ↦ by
    have hβN := trans h2 hβ
    have hY' : ZFSet.sep (Pre N β) Y ∈ N := sep_mem_of_definable (by zfdef [hPre]) hY
    obtain ⟨e, he, h3, h4, h5, h6⟩ := exists_enum hY' ZFSet.sep_subset (y₀ := ZFSet.pair s₀ ∅)
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs₀, h0X⟩, s₀, hs₀, ∅, h0X, rfl,
        fun x hx ↦ (ZFSet.notMem_empty x hx).elim⟩) (pre_inj hCH hβ)
    exact ⟨e, (mem_funsIn h1 hY).mpr ⟨he, h3⟩, h3, h4,
      fun a _ y _ h ↦ (ZFSet.mem_sep.mp (h5 a y h)).2,
      fun y hy h ↦ h6 y (ZFSet.mem_sep.mpr ⟨hy, h⟩)⟩
  -- the value of the coding at a stage and a code
  let V (β a s L : ZFSet.{u}) : Prop := ∃ e ∈ N, ZFSet.pair β e ∈ F ∧
    ZFSet.pair a (ZFSet.pair s L) ∈ e
  have hFi := isFunction_of_isFunc hFf
  have hV {β : ZFSet.{u}} (hβ : β ∈ aleph2In N) (a s L) :
      V β a s L ↔ ZFSet.pair a (ZFSet.pair s L) ∈ apply F β := by
    have hm := pair_apply_mem hFi ((dom_eq_of_isFunc hFf).symm ▸ hβ)
    exact ⟨fun ⟨e, _, h, h'⟩ ↦ apply_eq_of_mem hFi h ▸ h', fun h ↦
      ⟨_, apply_mem hF (trans h2 hβ), hm, h⟩⟩
  have hU : ZFSet.sUnion X ∈ N := sUnion_mem hX
  -- a set of triples given by the members of the stems or of the sets of promises
  have htr {Z : ZFSet.{u}} (hZ : Z ∈ N) {C : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
      (hC : Definable3 N C) : ∃ T ∈ N, ∀ β a z, ZFSet.pair β (ZFSet.pair a z) ∈ T ↔
        β ∈ aleph2In N ∧ a ∈ aleph1In N ∧ z ∈ Z ∧ ∃ s ∈ stems N, ∃ L ∈ X, C z s L ∧ V β a s L := by
    have hd : Definable1 N fun x ↦ ∃ β ∈ aleph2In N, ∃ a ∈ aleph1In N, ∃ z ∈ Z,
        x = ZFSet.pair β (ZFSet.pair a z) ∧ ∃ s ∈ stems N, ∃ L ∈ X, C z s L ∧ V β a s L := by
      simp only [V]
      zfdef [hC]
    refine ⟨_, sep_mem_of_definable hd (prod_mem h2 (prod_mem h1 hZ)), fun β a z ↦ ?_⟩
    rw [ZFSet.mem_sep, ZFSet.pair_mem_prod, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨h', β', -, a', -, z', -, he, h⟩
      obtain ⟨h3, he⟩ := ZFSet.pair_inj.mp he
      obtain ⟨h4, h5⟩ := ZFSet.pair_inj.mp he
      subst h3 h4 h5
      exact ⟨h'.1, h'.2.1, h'.2.2, h⟩
    · exact fun ⟨hβ, ha, hz, h⟩ ↦ ⟨⟨hβ, ha, hz⟩, β, hβ, a, ha, z, hz, rfl, h⟩
  obtain ⟨S, hSN, hSm⟩ := htr hωω (C := fun z s _ ↦ z ∈ s) (by zfdef)
  obtain ⟨E, hEN, hEm⟩ := htr hU (C := fun z _ L ↦ z ∈ L) (by zfdef)
  let D : Code.{u} := ⟨S, E, X⟩
  -- the value determines the stem and the promises
  have hval {β a s L : ZFSet.{u}} (hβ : β ∈ aleph2In N) (ha : a ∈ aleph1In N) (h : V β a s L) :
      D.st β a = rel s ∧ D.pr β a = L := by
    have hv := (hV hβ a s L).mp h
    have hP := (hFP β hβ).1
    have hsL := ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hP.1 hv)).2
    have hu {s' L' : ZFSet.{u}} (h' : V β a s' L') : s' = s ∧ L' = L := by
      have := (isFunction_of_isFunc hP).2 _ _ _ ((hV hβ a s' L').mp h') hv
      exact ZFSet.pair_inj.mp this
    constructor
    · refine funext fun i ↦ funext fun j ↦ propext ((hSm _ _ _).trans
        ⟨fun ⟨_, _, _, s', _, L', _, hz, h'⟩ ↦ (hu h').1 ▸ hz, fun hij ↦ ⟨hβ, ha,
          ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, zfNat_mem_omega j⟩, s, hsL.1, L, hsL.2,
          hij, h⟩⟩)
    · have hpr (x : ZFSet.{u}) : x ∈ D.pr β a ↔
          x ∈ ZFSet.sUnion X ∧ ZFSet.pair β (ZFSet.pair a x) ∈ E := ZFSet.mem_sep
      refine ZFSet.ext fun x ↦ ((hpr x).trans (and_congr_right fun _ ↦ hEm β a x)).trans
        ⟨fun ⟨_, _, _, _, s', _, L', _, hz, h'⟩ ↦ (hu h').2 ▸ hz, fun hx ↦ ?_⟩
      have hz : x ∈ ZFSet.sUnion X := ZFSet.mem_sUnion.mpr ⟨L, hsL.2, hx⟩
      exact ⟨hz, hβ, ha, hz, s, hsL.1, L, hsL.2, hx, h⟩
  -- every code has a value
  have hex {β a : ZFSet.{u}} (hβ : β ∈ aleph2In N) (ha : a ∈ aleph1In N) :
      ∃ s ∈ stems N, ∃ L ∈ X, V β a s L ∧ low L β = L := by
    obtain ⟨hP, -, h3, -⟩ := hFP β hβ
    obtain ⟨y, hy, -⟩ := hP.2 a ha
    have hyY := (ZFSet.pair_mem_prod.mp (hP.1 hy)).2
    obtain ⟨s, hs, L, hL, rfl, h⟩ := h3 a ha y hyY hy
    refine ⟨s, hs, L, hL, (hV hβ a s L).mpr hy,
      ZFSet.ext fun x ↦ ⟨fun h ↦ low_subset h, fun hx ↦ ?_⟩⟩
    obtain ⟨ζ, hζ, ν, -, rfl⟩ := h x hx
    exact pair_mem_low.mpr ⟨hx, hζ⟩
  have hXm {L : ZFSet.{u}} : L ∈ X ↔ L ∈ N ∧ L ⊆ promises N ∧ IsFiniteIn N L :=
    mem_nsvFinSubsetsIn hP
  have hfin {L : ZFSet.{u}} (hL : L ∈ X) : {x | x ∈ L}.Finite :=
    CohenSymmetry.finite_out (hXm.mp hL).2.2
  refine ⟨D, ⟨hSN, hEN, hX, fun β a x hx ↦ ((hEm β a x).mp hx).2.2.1, fun β hβ a ha ↦ ?_,
    fun β hβ a ha ↦ ?_, fun β hβ k f hf L hL hLβ ↦ ?_, fun β hβ ↦ ?_, fun L hL ↦ hfin hL,
    fun L hL x hx ↦ ?_, h0X, fun L hL L' hL' ↦ ?_, fun L hL γ hγ ↦ ?_⟩, fun ζ hζ ν hν ↦ ?_⟩
  · obtain ⟨s, hs, L, -, h, -⟩ := hex hβ ha
    rw [(hval hβ ha h).1]
    exact (ZFSet.mem_sep.mp hs).2.isStem
  · obtain ⟨s, -, L, hL, h, hl⟩ := hex hβ ha
    rw [(hval hβ ha h).2]
    exact ⟨hL, hl⟩
  · obtain ⟨s, hs, rfl⟩ := exists_graph (N := N) hf
    obtain ⟨-, -, -, h4⟩ := hFP β hβ
    obtain ⟨a, ha, h⟩ := h4 (ZFSet.pair s L) (ZFSet.pair_mem_prod.mpr ⟨hs, hL⟩)
      ⟨s, hs, L, hL, rfl, fun x hx ↦ by
        obtain ⟨ζ, -, ν, hν, rfl, -⟩ := mem_promises ((hXm.mp hL).2.1 hx)
        exact ⟨ζ, (pair_mem_low.mp (hLβ.symm ▸ hx)).2, ν, hν, rfl⟩⟩
    exact ⟨a, ha, hval hβ ha ((hV hβ a s L).mpr h)⟩
  · have := hval hβ (omega_subset_alephNatIn 1 ZFSet.omega_zero) ((hV hβ _ _ _).mpr (hFP β hβ).2.1)
    rw [this.1, this.2, hr₀]
    exact ⟨fun _ _ h ↦ h, rfl⟩
  · obtain ⟨ζ, hζ, ν, -, rfl, ha⟩ := mem_promises ((hXm.mp hL).2.1 hx)
    exact ⟨ζ, hζ, ν, rfl, fun i t h ↦ (ha.mem hζ h).2⟩
  · obtain ⟨h3, h4, h5⟩ := hXm.mp hL
    obtain ⟨h3', h4', h5'⟩ := hXm.mp hL'
    exact hXm.mpr ⟨union_mem h3 h3', fun x hx ↦ (ZFSet.mem_union.mp hx).elim (@h4 x) (@h4' x),
      isFiniteIn_union h3 h3' h5 h5'⟩
  · obtain ⟨h3, h4, h5⟩ := hXm.mp hL
    have hγN : γ ∈ N := trans (insert_mem h2 h2) hγ
    have he : low L γ = ZFSet.sep (fun x ↦ ∃ ζ ∈ γ, ∃ ν ∈ N, x = ZFSet.pair ζ ν) L := by
      refine ZFSet.ext fun x ↦ ZFSet.mem_sep.trans (Iff.trans ?_ ZFSet.mem_sep.symm)
      refine and_congr_right fun hx ↦ ⟨fun ⟨ζ, hζ, ν, he⟩ ↦ ⟨ζ, hζ, ν, ?_, he⟩,
        fun ⟨ζ, hζ, ν, _, he⟩ ↦ ⟨ζ, hζ, ν, he⟩⟩
      obtain ⟨ζ', -, ν', hν, rfl, -⟩ := mem_promises (h4 hx)
      exact (ZFSet.pair_inj.mp he).2 ▸ trans hn hν
    have hlN : low L γ ∈ N := he ▸ sep_mem_of_definable (by zfdef) h3
    exact hXm.mpr ⟨hlN, fun x hx ↦ h4 (low_subset hx),
      CohenSymmetry.finite_in hlN ((hfin hL).subset fun x hx ↦ low_subset hx)⟩
  · have hζN := trans h2 hζ
    have hiN := insert_mem hζN hζN
    have hν := (mem_cntSubsetsIn (prod_mem hω (fsDomain_mem hiN))).mp hν
    have hsub {β : ZFSet.{u}} (hβ : β ∈ insert ζ ζ) : β ∈ aleph2In N := by
      rcases ZFSet.mem_insert_iff.mp hβ with rfl | hβ
      exacts [hζ, isOrdinal_aleph2In.isTransitive _ hζ hβ]
    have hpr : ZFSet.pair ζ ν ∈ promises N := by
      refine pair_mem_promises.mpr ⟨hζ, (mem_cntSubsetsIn (prod_mem hω (fsDomain_mem h2))).mpr
        ⟨hν.1, fun y hy ↦ ?_, hν.2.2⟩, fun y hy ↦ ?_⟩
      all_goals
        obtain ⟨i, hi, t, ht, rfl⟩ := ZFSet.mem_prod.mp (hν.2.1 hy)
        have ht := (mem_fsDomain hiN).mp ht
        have ht' : t ∈ fsDomain N (aleph2In N) := (mem_fsDomain h2).mpr ⟨ht.1, fun z hz ↦ by
          obtain ⟨β, hβ, a, ha, rfl⟩ := ZFSet.mem_prod.mp (ht.2.1 hz)
          exact ZFSet.pair_mem_prod.mpr ⟨hsub hβ, ha⟩, ht.2.2⟩
      · exact ZFSet.pair_mem_prod.mpr ⟨hi, ht'⟩
      · exact ⟨i, hi, t, ht', rfl, fun z hz ↦ ZFSet.mem_prod.mp (ht.2.1 hz)⟩
    have hsN := singleton_mem (pair_mem hζN hν.1)
    refine hXm.mpr ⟨hsN, fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hpr, CohenSymmetry.finite_in hsN
      ((Set.finite_singleton (ZFSet.pair ζ ν)).subset fun x hx ↦ ZFSet.mem_singleton.mp hx)⟩

end TopologyByExample.Forcing.Tower
