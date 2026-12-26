/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.Properties
import TopologyByExample.Forcing.Internal.HTheta
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Iteration.FiniteSupport

/-!
# Extensions with no new `ω₁`-sequences

Let `N` be a transitive model containing the transitive model `M`, such that every function in `N`
from `ω₁` of `M` into a member of `M` belongs to `M`. Then a set in `N` of size at most `ℵ₁` which
is a subset of a member of `M` belongs to `M`. So the two models have the same `ω₁`, `ω₂`, reals and
subsets of `ω₁`, and they agree about every statement on sets of at most `ℵ₁` reals. This applies to
CH, to whether each of `𝔰`, `𝔟`, `𝔡`, `cov(ℳ)` and `non(ℳ)` is `ℵ₁`, to Borel's conjecture, to the
existence of Souslin trees, and to partitions of Cantor space into `ℵ₁` closed sets. An uncountable
`Q`-set in `N` has a subset of size `ℵ₁`, which is a `Q`-set in `M`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The model `N` contains `M`, and every function in `N` from `ω₁` of `M` into a member of `M`
belongs to `M`. -/
structure NoNewAleph1Sequences (M N : Set ZFSet.{u}) [TransitiveModel M] : Prop where
  subset : M ⊆ N
  mem : ∀ Z ∈ M, ∀ f ∈ N, ZFSet.IsFunc (aleph1In M) Z f → f ∈ M

theorem pair_apply {a b f x : ZFSet.{u}} (hf : ZFSet.IsFunc a b f) (hx : x ∈ a) :
    ZFSet.pair x (apply f x) ∈ f :=
  pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hx)

/-- The graph of a function has at most as many elements as its domain. -/
theorem graph_le {N : Set ZFSet.{u}} [TransitiveModel N] {a b f : ZFSet.{u}} (ha : a ∈ N)
    (hf : f ∈ N) (hfb : ZFSet.IsFunc a b f) : HasInjectionIn N f a := by
  have hP : Definable2 N (fun x p ↦ ∃ y ∈ ran f, p = ZFSet.pair x y) :=
    (DefinablePred.bex_const trans (ran_mem hf) (PureDelta0.isPair 1 0 2).toDefinablePred).of_iff
      fun _ _ ↦ Iff.rfl
  obtain ⟨F, hF, hFf, h⟩ := exists_selector_of_definable ha hf hP fun x hx ↦
    ⟨_, pair_apply hfb hx, apply f x, mem_ran.mpr ⟨x, pair_apply hfb hx⟩, rfl⟩
  refine hasInjectionIn_of_hasSurjectionIn hf ha ⟨F, hF, hFf, fun p hp ↦ ?_⟩
  obtain ⟨x, hx, y, -, rfl⟩ := ZFSet.mem_prod.mp (hfb.1 hp)
  have hm := pair_apply hFf hx
  obtain ⟨z, -, he⟩ := h x hx
  have hz := (ZFSet.pair_mem_prod.mp (hFf.1 hm)).2
  rw [he] at hz hm
  exact ⟨x, hx, (isFunction_of_isFunc hfb).2 x z y hz hp ▸ hm⟩

private theorem inTreeBody_inter {x T : ZFSet.{u}} :
    InTreeBody x (T ∩ rndBinSeqs) ↔ InTreeBody x T :=
  ⟨fun h s hs hx ↦ (ZFSet.mem_inter.mp (h s hs hx)).1,
    fun h s hs hx ↦ ZFSet.mem_inter.mpr ⟨h s hs hx, hs⟩⟩

/-- Replace each member of a family by its set of finite binary sequences. -/
private theorem exists_traces {N : Set ZFSet.{u}} [TransitiveModel N] {F : ZFSet.{u}}
    (hF : F ∈ N) : ∃ t ∈ N, ZFSet.IsFunc F (powersetIn N rndBinSeqs) t ∧
      ∀ T ∈ F, apply t T = T ∩ rndBinSeqs := by
  have hB : rndBinSeqs.{u} ∈ N := rndBinSeqs_mem
  have hP : Definable2 N (fun T S ↦ S = T ∩ rndBinSeqs) := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ (∀ s ∈ ρ 1, s ∈ ρ 0 ∧ s ∈ ρ 2) ∧
        ∀ s ∈ ρ 2, s ∈ ρ 0 → s ∈ ρ 1) :=
      (PureDelta0.ball 1 ((PureDelta0.mem 0 1).and (PureDelta0.mem 0 3))).and
        (PureDelta0.ball 2 ((PureDelta0.mem 0 1).imp (PureDelta0.mem 0 2)))
    refine (h.toDefinable2 (M := N) [rndBinSeqs] (by simp [hB])).of_iff fun ρ _ ↦ ?_
    change ((∀ s ∈ ρ 1, s ∈ ρ 0 ∧ s ∈ rndBinSeqs) ∧ ∀ s ∈ rndBinSeqs, s ∈ ρ 0 → s ∈ ρ 1) ↔
      ρ 1 = ρ 0 ∩ rndBinSeqs
    refine ⟨fun ⟨h, h'⟩ ↦ ZFSet.ext fun s ↦ ?_, fun h ↦ ?_⟩
    · rw [ZFSet.mem_inter]
      exact ⟨h s, fun hs ↦ h' s hs.2 hs.1⟩
    · rw [h]
      exact ⟨fun s hs ↦ ZFSet.mem_inter.mp hs, fun s hs hs' ↦ ZFSet.mem_inter.mpr ⟨hs', hs⟩⟩
  exact exists_selector_of_definable hF (powersetIn_mem hB) hP fun T hT ↦
    ⟨_, (mem_powersetIn hB).mpr ⟨inter_mem (trans hF hT) hB,
      fun s hs ↦ (ZFSet.mem_inter.mp hs).2⟩, rfl⟩

theorem ran_subset {a b f : ZFSet.{u}} (hf : ZFSet.IsFunc a b f) : ran f ⊆ b := fun _ hy ↦
  let ⟨_, h⟩ := mem_ran.mp hy
  (ZFSet.pair_mem_prod.mp (hf.1 h)).2

private theorem surj_ran {N : Set ZFSet.{u}} {a b f : ZFSet.{u}} (hf : f ∈ N)
    (hfb : ZFSet.IsFunc a b f) : HasSurjectionIn N a (ran f) := by
  refine ⟨f, hf, ⟨fun p hp ↦ ?_, hfb.2⟩, fun y hy ↦ ?_⟩
  · obtain ⟨x, hx, y, -, rfl⟩ := ZFSet.mem_prod.mp (hfb.1 hp)
    exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hp⟩⟩
  · obtain ⟨x, h⟩ := mem_ran.mp hy
    exact ⟨x, (ZFSet.pair_mem_prod.mp (hfb.1 h)).1, h⟩

theorem small_of_countable {N : Set ZFSet.{u}} [TransitiveModel N] {a : ZFSet.{u}}
    (ha : a ∈ N) (hc : IsCountableIn N a) :
    HasInjectionIn N a (aleph1In N) :=
  hasInjectionIn_trans ha omega_mem aleph1In_mem hc
    (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)

theorem hasInjectionIn_omega_aleph1In {N : Set ZFSet.{u}} [TransitiveModel N] :
    HasInjectionIn N ZFSet.omega.{u} (aleph1In N) :=
  hasInjectionIn_of_subset omega_mem omega_subset_aleph1In

namespace NoNewAleph1Sequences

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
  (h : NoNewAleph1Sequences M N) {a b f Y Z : ZFSet.{u}}

include h

omit [TransitiveModel N] in
/-- An injection of the smaller model is one of the larger model. -/
theorem up (hab : HasInjectionIn M a b) : HasInjectionIn N a b :=
  let ⟨e, he, hi⟩ := hab
  ⟨e, h.subset he, hi⟩

private theorem small_mem' (hY : Y ∈ N) (hZ : Z ∈ M) (hYZ : Y ⊆ Z)
    (hs : HasInjectionIn N Y (aleph1In M)) :
    Y ∈ M ∧ HasInjectionIn M Y (aleph1In M) := by
  by_cases hne : ∃ y, y ∈ Y
  swap
  · obtain rfl : Y = ∅ := ZFSet.ext fun y ↦
      ⟨fun hy ↦ (hne ⟨y, hy⟩).elim, fun hy ↦ (ZFSet.notMem_empty _ hy).elim⟩
    exact ⟨empty_mem _, hasInjectionIn_of_subset (empty_mem _) (ZFSet.empty_subset _)⟩
  obtain ⟨y₀, hy₀⟩ := hne
  obtain ⟨g, hg, hgf, hgs⟩ :=
    hasSurjectionIn_of_hasInjectionIn hY (h.subset aleph1In_mem) hy₀ hs
  have hgM := h.mem Z hZ g hg ⟨fun z hz ↦ by
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hgf.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hYZ hb⟩, hgf.2⟩
  have he : Y = ran g := by
    ext y
    exact ⟨fun hy ↦ let ⟨n, _, h⟩ := hgs y hy
      mem_ran.mpr ⟨n, h⟩, fun hy ↦ ran_subset hgf hy⟩
  have hYM : Y ∈ M := he ▸ ran_mem hgM
  exact ⟨hYM, hasInjectionIn_of_hasSurjectionIn hYM aleph1In_mem ⟨g, hgM, hgf, hgs⟩⟩

private theorem func_mem' (ha : a ∈ M) (hs : HasInjectionIn N a (aleph1In M)) (hZ : Z ∈ M)
    (hf : f ∈ N) (hfZ : ZFSet.IsFunc a Z f) : f ∈ M :=
  (h.small_mem' hf (prod_mem ha hZ) hfZ.1 (hasInjectionIn_trans hf (h.subset ha)
    (h.subset aleph1In_mem) (graph_le (h.subset ha) hf hfZ) hs)).1

private theorem inj_down' (ha : a ∈ M) (hb : b ∈ M) (hs : HasInjectionIn N a (aleph1In M))
    (hab : HasInjectionIn N a b) : HasInjectionIn M a b :=
  let ⟨e, he, hi⟩ := hab
  ⟨e, h.func_mem' ha hs hb he hi.1, hi⟩

/-- The two models have the same `ω₁`. -/
theorem aleph1In_eq : aleph1In N = aleph1In M := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  refine (eq_cardSuccIn_of_char omega_mem isOrdinal_aleph1In (fun hi ↦ ?_) fun α hα ↦
    h.up (isCountableIn_of_mem_aleph1In hα)).symm
  exact not_isCountableIn_aleph1In (h.inj_down' h1 omega_mem (hasInjectionIn_refl (h.subset h1)) hi)

/-- The two models have the same `ω₂`. -/
theorem aleph2In_eq : aleph2In N = aleph2In M := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have h2 : aleph2In M ∈ M := aleph2In_mem
  unfold aleph2In
  rw [h.aleph1In_eq]
  refine (eq_cardSuccIn_of_char (h.subset h1) isOrdinal_aleph2In (fun hi ↦ ?_) fun α hα ↦
    h.up (hasInjectionIn_of_mem_cardSuccIn h1 hα)).symm
  exact not_hasInjectionIn_aleph2In_aleph1In (h.inj_down' h2 h1 hi hi)

/-- A set of size at most `ℵ₁` contained in a member of the smaller model belongs to it, and has
size at most `ℵ₁` there. -/
theorem small_mem (hY : Y ∈ N) (hZ : Z ∈ M) (hYZ : Y ⊆ Z) (hs : HasInjectionIn N Y (aleph1In N)) :
    Y ∈ M ∧ HasInjectionIn M Y (aleph1In M) :=
  h.small_mem' hY hZ hYZ (h.aleph1In_eq ▸ hs)

/-- A function from a set of size at most `ℵ₁` into a member of the smaller model belongs to
it. -/
theorem func_mem (ha : a ∈ M) (hs : HasInjectionIn N a (aleph1In N)) (hZ : Z ∈ M) (hf : f ∈ N)
    (hfZ : ZFSet.IsFunc a Z f) : f ∈ M :=
  h.func_mem' ha (h.aleph1In_eq ▸ hs) hZ hf hfZ

/-- A countable set contained in a member of the smaller model belongs to it and is countable
there. -/
theorem countable_mem (hY : Y ∈ N) (hZ : Z ∈ M) (hYZ : Y ⊆ Z) (hc : IsCountableIn N Y) :
    Y ∈ M ∧ IsCountableIn M Y := by
  have hs := small_of_countable hY hc
  have hYM := (h.small_mem hY hZ hYZ hs).1
  exact ⟨hYM, h.inj_down' hYM omega_mem (h.aleph1In_eq ▸ hs) hc⟩

/-- The two models have the same subsets of a set of size at most `ℵ₁`. -/
theorem powersetIn_eq (ha : a ∈ M) (hs : HasInjectionIn N a (aleph1In N)) :
    powersetIn N a = powersetIn M a := by
  ext x
  rw [mem_powersetIn (h.subset ha), mem_powersetIn ha]
  refine ⟨fun ⟨hx, hxa⟩ ↦ ⟨(h.small_mem hx ha hxa ?_).1, hxa⟩, fun ⟨hx, hxa⟩ ↦ ⟨h.subset hx, hxa⟩⟩
  exact hasInjectionIn_trans hx (h.subset ha) aleph1In_mem (hasInjectionIn_of_subset hx hxa) hs

/-- The two models have the same functions from a countable set to a given set. -/
theorem funsIn_eq (ha : a ∈ M) (hs : HasInjectionIn N a (aleph1In N)) (hZ : Z ∈ M) :
    funsIn N a Z = funsIn M a Z := by
  ext x
  rw [mem_funsIn (h.subset ha) (h.subset hZ), mem_funsIn ha hZ]
  exact ⟨fun ⟨hx, hf⟩ ↦ ⟨h.func_mem ha hs hZ hx hf, hf⟩, fun ⟨hx, hf⟩ ↦ ⟨h.subset hx, hf⟩⟩

/-- The two models have the same subsets of `ω`. -/
theorem powersetIn_omega_eq : powersetIn N ZFSet.omega = powersetIn M ZFSet.omega :=
  h.powersetIn_eq omega_mem hasInjectionIn_omega_aleph1In

/-- The two models have the same subsets of `ω₁`. -/
theorem powersetIn_aleph1In_eq :
    powersetIn N (aleph1In N) = powersetIn M (aleph1In M) := by
  have e := h.powersetIn_eq (aleph1In_mem (M := M))
    (h.aleph1In_eq ▸ hasInjectionIn_refl aleph1In_mem)
  rwa [h.aleph1In_eq]

/-- The two models have the same functions from `ω` to `ω`. -/
theorem omegaFunsIn_eq : omegaFunsIn N = omegaFunsIn M := by
  ext x
  rw [mem_omegaFunsIn, mem_omegaFunsIn]
  exact ⟨fun ⟨hx, hf⟩ ↦ ⟨h.func_mem omega_mem hasInjectionIn_omega_aleph1In omega_mem hx hf, hf⟩,
    fun ⟨hx, hf⟩ ↦ ⟨h.subset hx, hf⟩⟩

/-- The two models have the same points of Cantor space. -/
theorem cantorRealsIn_eq : cantorRealsIn N = cantorRealsIn M :=
  h.funsIn_eq omega_mem hasInjectionIn_omega_aleph1In (trans omega_mem (zfNat_mem_omega 2))

private theorem powersetIn_binSeqs_eq : powersetIn N rndBinSeqs = powersetIn M rndBinSeqs :=
  h.powersetIn_eq rndBinSeqs_mem (small_of_countable rndBinSeqs_mem isCountableIn_rndBinSeqs)

theorem small_up (hs : HasInjectionIn M a (aleph1In M)) :
    HasInjectionIn N a (aleph1In N) :=
  h.aleph1In_eq ▸ h.up hs

private theorem countable_iff (ha : a ∈ M) : IsCountableIn N a ↔ IsCountableIn M a :=
  ⟨fun hc ↦ (h.countable_mem (h.subset ha) ha (fun _ hx ↦ hx) hc).2, h.up⟩

/-- The two models agree about CH. -/
theorem chIn_iff : CHIn N ↔ CHIn M := by
  unfold CHIn
  have hP : powersetIn M ZFSet.omega ∈ M := powersetIn_mem omega_mem
  rw [h.powersetIn_omega_eq]
  exact ⟨fun hs ↦ (h.small_mem (h.subset hP) hP (fun _ hx ↦ hx) hs).2, h.small_up⟩

/-- If `𝔠 = ℵ₂` in the smaller model, then also in the larger one. -/
theorem continuumEqAleph2In (hc : ContinuumEqAleph2In M) : ContinuumEqAleph2In N := by
  unfold ContinuumEqAleph2In
  rw [h.powersetIn_omega_eq, h.aleph2In_eq]
  exact ⟨h.up hc.1, h.up hc.2⟩

/-- The two models agree about `𝔰 = ℵ₁`. -/
theorem splittingNumberEqAleph1In_iff :
    SplittingNumberEqAleph1In N ↔ SplittingNumberEqAleph1In M := by
  unfold SplittingNumberEqAleph1In
  rw [h.powersetIn_omega_eq]
  refine ⟨fun ⟨F, hF, hi, h1, hs⟩ ↦ ?_, fun ⟨F, hF, hi, h1, hs⟩ ↦ ⟨F, h.subset hF, hi,
    h.small_up h1, hs⟩⟩
  obtain ⟨hFM, h1M⟩ := h.small_mem hF (powersetIn_mem omega_mem) (fun S hS ↦
    h.powersetIn_omega_eq ▸ (mem_powersetIn omega_mem).mpr ⟨trans hF hS, (hi S hS).1⟩) h1
  exact ⟨F, hFM, hi, h1M, hs⟩

/-- The two models agree about `𝔟 = ℵ₁`. -/
theorem boundingNumberEqAleph1In_iff :
    BoundingNumberEqAleph1In N ↔ BoundingNumberEqAleph1In M := by
  unfold BoundingNumberEqAleph1In IsUnboundedIn
  rw [h.omegaFunsIn_eq]
  refine ⟨fun ⟨F, hF, h1, hs, hu⟩ ↦ ?_, fun ⟨F, hF, h1, hu⟩ ↦ ⟨F, h.subset hF, h.small_up h1, hu⟩⟩
  obtain ⟨hFM, h1M⟩ := h.small_mem hF omegaFunsIn_mem hs h1
  exact ⟨F, hFM, h1M, hs, hu⟩

/-- The two models agree about `𝔡 = ℵ₁`. -/
theorem dominatingNumberEqAleph1In_iff :
    DominatingNumberEqAleph1In N ↔ DominatingNumberEqAleph1In M := by
  unfold DominatingNumberEqAleph1In IsDominatingIn
  rw [h.omegaFunsIn_eq]
  refine ⟨fun ⟨F, hF, h1, hs, hu⟩ ↦ ?_, fun ⟨F, hF, h1, hu⟩ ↦ ⟨F, h.subset hF, h.small_up h1, hu⟩⟩
  obtain ⟨hFM, h1M⟩ := h.small_mem hF omegaFunsIn_mem hs h1
  exact ⟨F, hFM, h1M, hs, hu⟩

private theorem trees_subset (hF : f ∈ N) (hn : ∀ T ∈ f, IsNowhereDenseTree T) :
    f ⊆ powersetIn M rndBinSeqs := fun T hT ↦
  h.powersetIn_binSeqs_eq ▸ (mem_powersetIn rndBinSeqs_mem).mpr ⟨trans hF hT, (hn T hT).1⟩

/-- The two models agree about `cov(ℳ) = ℵ₁`. -/
theorem meagreCoveringEqAleph1In_iff :
    MeagreCoveringEqAleph1In N ↔ MeagreCoveringEqAleph1In M := by
  unfold MeagreCoveringEqAleph1In
  rw [h.cantorRealsIn_eq]
  refine ⟨fun ⟨F, hF, h1, hs, hu⟩ ↦ ?_, fun ⟨F, hF, h1, hu⟩ ↦ ⟨F, h.subset hF, h.small_up h1, hu⟩⟩
  obtain ⟨hFM, h1M⟩ := h.small_mem hF (powersetIn_mem rndBinSeqs_mem) (h.trees_subset hF hs) h1
  exact ⟨F, hFM, h1M, hs, hu⟩

/-- The two models agree about `non(ℳ) = ℵ₁`. -/
theorem meagreUniformityEqAleph1In_iff :
    MeagreUniformityEqAleph1In N ↔ MeagreUniformityEqAleph1In M := by
  unfold MeagreUniformityEqAleph1In
  rw [h.cantorRealsIn_eq]
  constructor
  · rintro ⟨X, hX, h1, hs, hu⟩
    obtain ⟨hXM, h1M⟩ := h.small_mem hX cantorRealsIn_mem hs h1
    exact ⟨X, hXM, h1M, hs, fun F hF hc hn ↦ hu F (h.subset hF) (h.up hc) hn⟩
  · rintro ⟨X, hX, h1, hs, hu⟩
    refine ⟨X, h.subset hX, h.small_up h1, hs, fun F hF hc hn ↦ ?_⟩
    obtain ⟨hFM, hcM⟩ :=
      h.countable_mem hF (powersetIn_mem rndBinSeqs_mem) (h.trees_subset hF hn) hc
    exact hu F hFM hcM hn

/-- The two models agree about Borel's conjecture. -/
theorem borelIn_iff : BorelIn N ↔ BorelIn M := by
  unfold BorelIn
  rw [h.omegaFunsIn_eq]
  constructor
  · exact fun hB X hX hs h1 hi hn hf ↦
      (h.countable_iff hX).mp (hB X (h.subset hX) hs (h.small_up h1) hi hn hf)
  · intro hB X hX hs h1 hi hn hf
    obtain ⟨hXM, h1M⟩ := h.small_mem hX omegaFunsIn_mem hs h1
    exact h.up (hB X hXM hs h1M hi hn hf)

/-- The two models agree about the existence of Souslin trees. -/
theorem existsBinarySouslinTreeIn_iff :
    ExistsBinarySouslinTreeIn N ↔ ExistsBinarySouslinTreeIn M := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have h2 : zfNat.{u} 2 ∈ M := trans omega_mem (zfNat_mem_omega 2)
  constructor
  · rintro ⟨T, hT, hS⟩
    have hTZ : T ⊆ powersetIn M (ZFSet.prod (aleph1In M) (zfNat 2)) := fun t ht ↦ by
      obtain ⟨α, hα, hf⟩ := hS.1 t ht
      have hα' : α ∈ aleph1In M := h.aleph1In_eq ▸ hα
      have htM := h.func_mem (trans h1 hα')
        (small_of_countable (trans aleph1In_mem hα) (isCountableIn_of_mem_aleph1In hα)) h2
        (trans hT ht) hf
      refine (mem_powersetIn (prod_mem h1 h2)).mpr ⟨htM, fun p hp ↦ ?_⟩
      obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
      exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_aleph1In.isTransitive _ hα' hx, hy⟩
    obtain ⟨hTM, -⟩ := h.small_mem hT (powersetIn_mem (prod_mem h1 h2)) hTZ
      (souslinTree_empty_and_inj hT hS).2
    unfold IsBinarySouslinTreeIn at hS
    rw [h.aleph1In_eq] at hS
    obtain ⟨hl, hne, hr, hs, hn, ha⟩ := hS
    exact ⟨T, hTM, hl, hne, hr, hs, hn, fun A hA hAT hAa ↦
      (h.countable_iff hA).mp (ha A (h.subset hA) hAT hAa)⟩
  · rintro ⟨T, hT, hS⟩
    have hTs := h.small_up (souslinTree_empty_and_inj hT hS).2
    refine ⟨T, h.subset hT, ?_⟩
    unfold IsBinarySouslinTreeIn at hS ⊢
    rw [h.aleph1In_eq]
    obtain ⟨hl, hne, hr, hs, hn, ha⟩ := hS
    exact ⟨hl, hne, hr, hs, hn, fun A hA hAT hAa ↦ h.up (ha A
      (h.small_mem hA hT hAT (hasInjectionIn_trans hA (h.subset hT) aleph1In_mem
        (hasInjectionIn_of_subset hA hAT) hTs)).1 hAT hAa)⟩

/-- The two models agree about whether Cantor space is a union of `ℵ₁` disjoint nonempty closed
sets. -/
theorem closedPartitionIn_iff : ClosedPartitionIn N ↔ ClosedPartitionIn M := by
  unfold ClosedPartitionIn
  rw [h.cantorRealsIn_eq]
  constructor
  · rintro ⟨K, hK, h1, hu, hne, hK'⟩
    obtain ⟨t, ht, htf, htT⟩ := exists_traces hK
    have hR := ran_mem ht
    have htr {T : ZFSet.{u}} (hT : T ∈ K) : ZFSet.pair T (T ∩ rndBinSeqs) ∈ t :=
      htT T hT ▸ pair_apply htf hT
    have hran {S : ZFSet.{u}} (hS : S ∈ ran t) : ∃ T ∈ K, S = T ∩ rndBinSeqs := by
      obtain ⟨T, hp⟩ := mem_ran.mp hS
      have hT := (ZFSet.pair_mem_prod.mp (htf.1 hp)).1
      exact ⟨T, hT, (isFunction_of_isFunc htf).2 T _ _ hp (htr hT)⟩
    have hinj : HasInjectionIn N K (ran t) := by
      refine ⟨t, ht, ⟨fun p hp ↦ ?_, htf.2⟩, fun T₁ hT₁ T₂ hT₂ S _ hS₁ hS₂ ↦ ?_⟩
      · obtain ⟨x, hx, y, -, rfl⟩ := ZFSet.mem_prod.mp (htf.1 hp)
        exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hp⟩⟩
      · have he : T₁ ∩ rndBinSeqs = T₂ ∩ rndBinSeqs :=
          ((isFunction_of_isFunc htf).2 T₁ _ _ (htr hT₁) hS₁).trans
            ((isFunction_of_isFunc htf).2 T₂ _ _ (htr hT₂) hS₂).symm
        obtain ⟨x, hx, hxT⟩ := hne T₁ hT₁
        exact (hK' x hx).unique ⟨hT₁, hxT⟩
          ⟨hT₂, inTreeBody_inter.mp (he ▸ inTreeBody_inter.mpr hxT)⟩
    obtain ⟨hRM, h1M⟩ := h.small_mem hR (powersetIn_mem rndBinSeqs_mem)
      (h.powersetIn_binSeqs_eq ▸ ran_subset htf) (hasInjectionIn_trans hR hK aleph1In_mem
        (hasInjectionIn_of_hasSurjectionIn hR hK (surj_ran ht htf)) h1)
    refine ⟨ran t, hRM, h1M, fun hc ↦ hu (isCountableIn_of_hasInjectionIn hK hR hinj (h.up hc)),
      fun S hS ↦ ?_, fun x hx ↦ ?_⟩
    · obtain ⟨T, hT, rfl⟩ := hran hS
      obtain ⟨x, hx, hxT⟩ := hne T hT
      exact ⟨x, hx, inTreeBody_inter.mpr hxT⟩
    · obtain ⟨T, ⟨hT, hxT⟩, hun⟩ := hK' x hx
      refine ⟨T ∩ rndBinSeqs, ⟨mem_ran.mpr ⟨T, htr hT⟩, inTreeBody_inter.mpr hxT⟩, ?_⟩
      rintro S ⟨hS, hxS⟩
      obtain ⟨T', hT', rfl⟩ := hran hS
      rw [hun T' ⟨hT', inTreeBody_inter.mp hxS⟩]
  · rintro ⟨K, hK, h1, hu, hK'⟩
    exact ⟨K, h.subset hK, h.small_up h1, fun hc ↦ hu ((h.countable_iff hK).mp hc), hK'⟩

/-- If the larger model has an uncountable `Q`-set, then so has the smaller one. -/
theorem existsQSetIn (hQ : ExistsQSetIn N) : ExistsQSetIn M := by
  obtain ⟨X, hX, hXu, hXC, hQ⟩ := hQ
  have h1 : aleph1In N ∈ N := aleph1In_mem
  obtain ⟨e, he, hef, hei⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hX hXu
  have hsub : ran e ⊆ X := ran_subset hef
  have hR := ran_mem he
  have hunc : ¬ IsCountableIn N (ran e) := fun hc ↦ not_isCountableIn_aleph1In (M := N)
    (isCountableIn_of_hasInjectionIn h1 hR ⟨e, he, ⟨fun p hp ↦ by
      obtain ⟨x, hx, y, -, rfl⟩ := ZFSet.mem_prod.mp (hef.1 hp)
      exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hp⟩⟩, hef.2⟩,
      fun x hx y hy z hz ↦ hei x hx y hy z (hsub hz)⟩ hc)
  have hRC : ran e ⊆ cantorRealsIn M := fun x hx ↦ h.cantorRealsIn_eq ▸ hXC (hsub hx)
  obtain ⟨hRM, -⟩ := h.small_mem hR cantorRealsIn_mem hRC
    (hasInjectionIn_of_hasSurjectionIn hR h1 (surj_ran he hef))
  refine ⟨ran e, hRM, fun hc ↦ hunc (h.up hc), hRC, fun A hA hAR ↦ ?_⟩
  obtain ⟨F, hF, hFc, hFA⟩ := hQ A (h.subset hA) fun x hx ↦ hsub (hAR hx)
  obtain ⟨t, ht, htf, htT⟩ := exists_traces hF
  have hT := ran_mem ht
  obtain ⟨hTM, hTc⟩ := h.countable_mem hT (powersetIn_mem rndBinSeqs_mem)
    (h.powersetIn_binSeqs_eq ▸ ran_subset htf)
    (isCountableIn_of_hasSurjectionIn hT hF (surj_ran ht htf) hFc)
  refine ⟨ran t, hTM, hTc, fun x hx ↦ (hFA x (hsub hx)).trans ⟨?_, ?_⟩⟩
  · rintro ⟨T, hT, hxT⟩
    exact ⟨T ∩ rndBinSeqs, mem_ran.mpr ⟨T, htT T hT ▸ pair_apply htf hT⟩,
      inTreeBody_inter.mpr hxT⟩
  · rintro ⟨S, hS, hxS⟩
    obtain ⟨T, hp⟩ := mem_ran.mp hS
    have hT := (ZFSet.pair_mem_prod.mp (htf.1 hp)).1
    rw [← apply_eq_of_mem (isFunction_of_isFunc htf) hp, htT T hT] at hxS
    exact ⟨T, hT, inTreeBody_inter.mp hxS⟩

end NoNewAleph1Sequences

end TopologyByExample.Forcing
