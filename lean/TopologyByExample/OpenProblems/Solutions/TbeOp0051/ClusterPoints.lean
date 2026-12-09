/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Ultrafilter
public import Mathlib.Topology.Algebra.Group.Pointwise
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Many cluster points of injective sequences

This file proves the first two counting steps of the proof of the case `M = 1` of Theorem 10 of
A. H. Tomita, *A van Douwen-like ZFC theorem for small powers of countably compact groups without
non-trivial convergent sequences*, Topology Appl. 259 (2019) 347–364. They replace his Lemma 5,
Proposition 6 and the counting in Proposition 7, which work for non-torsion groups; we assume the
group torsion-free, which suffices for our application. The arguments here are our own, standard
ones (Tomita states without proof that such sequences have continuum many accumulation points).

* `continuum_le_mk_clusterPts`: in a regular Hausdorff countably compact space without nontrivial
  convergent sequences, every injective sequence has at least continuum many cluster points. The
  proof is a Cantor scheme of countably generated filters on `ℕ`: each such filter along which
  the sequence does not converge splits into two finer ones whose images lie in open sets with
  disjoint closures.
* `mk_setOf_exists_zsmul_mem_lt`: in a torsion-free abelian group, the set of elements having a
  nonzero multiple in a set of size less than the continuum also has size less than the
  continuum.
* `exists_clusterPt_not_zsmul_mem`: the combination of the two in a Hausdorff countably compact
  topological group.
* `exists_free_ultrafilter_of_mapClusterPt`: a cluster point of a sequence is the limit of the
  sequence along a free ultrafilter.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology Set
open scoped Cardinal

namespace TopologyByExample.Tomita

/-- A cluster point of a sequence is its limit along some free ultrafilter on `ℕ`. -/
theorem exists_free_ultrafilter_of_mapClusterPt {X : Type} [TopologicalSpace X] {y : ℕ → X}
    {a : X} (h : MapClusterPt a atTop y) :
    ∃ U : Ultrafilter ℕ, (U : Filter ℕ) ≤ cofinite ∧ Tendsto y U (𝓝 a) := by
  rw [Nat.cofinite_eq_atTop]
  exact mapClusterPt_iff_ultrafilter.mp h

section Scheme

variable {X : Type} [TopologicalSpace X] [RegularSpace X] [T2Space X] [CountablyCompactSpace X]

/-- One splitting step of the Cantor scheme: a countably generated proper filter `F ≤ atTop`
has two countably generated proper refinements along which `y` lies eventually in two open sets
with disjoint closures. -/
private theorem exists_split
    (hconv : ∀ (s : ℕ → X) (x : X), Tendsto s atTop (𝓝 x) → ∀ᶠ n in atTop, s n = x)
    {y : ℕ → X} (hy : Function.Injective y) (F : Filter ℕ) [F.NeBot] [F.IsCountablyGenerated]
    (hF : F ≤ atTop) :
    ∃ G : Bool → Filter ℕ, (∀ j, G j ≤ F ∧ (G j).NeBot ∧ (G j).IsCountablyGenerated) ∧
      ∃ W : Bool → Set X, (∀ i j, i ≠ j → Disjoint (closure (W i)) (closure (W j))) ∧
        ∀ j, ∀ᶠ n in G j, y n ∈ W j := by
  -- a cluster point `p` of `y` along `F`
  obtain ⟨p, -, hp⟩ :=
    CountablyCompactSpace.isCountablyCompact_univ (f := map y F) (le_principal_iff.2 univ_mem)
  -- `y` does not converge to `p` along `F`
  have hnt : ¬ Tendsto y F (𝓝 p) := by
    intro ht
    obtain ⟨s, hs⟩ := F.exists_seq_tendsto
    have h1 := hconv (y ∘ s) p (ht.comp hs)
    have h2 : Tendsto s atTop atTop := hs.mono_right hF
    obtain ⟨n, hn1, hn2⟩ := (h1.and (h2.eventually_ne_atTop 0)).exists
    have h3 := (h1.and (h2.eventually_ne_atTop (s n))).exists
    obtain ⟨m, hm1, hm2⟩ := h3
    exact hm2 (hy (hm1.trans hn1.symm))
  obtain ⟨U, hU, hUev⟩ : ∃ U ∈ 𝓝 p, ¬ ∀ᶠ n in F, y n ∈ U := by
    by_contra! h
    exact hnt fun U hU => h U hU
  obtain ⟨O, hOU, hO, hpO⟩ := mem_nhds_iff.1 hU
  have hfr : ∃ᶠ n in F, y n ∈ Oᶜ := by
    rw [Filter.Frequently]
    intro h
    exact hUev (h.mono fun n hn => hOU (by simpa using hn))
  rw [frequently_iff_neBot] at hfr
  set G' := F ⊓ 𝓟 {n | y n ∈ Oᶜ}
  obtain ⟨q, -, hq⟩ :=
    CountablyCompactSpace.isCountablyCompact_univ (f := map y G') (le_principal_iff.2 univ_mem)
  have hqO : q ∈ Oᶜ := by
    have : Oᶜ ∈ map y G' := mem_map.2 (mem_inf_of_right (mem_principal_self _))
    simpa [hO.isClosed_compl.closure_eq] using hq.mem_closure_of_mem _ this
  have hpq : p ≠ q := fun h => hqO (h ▸ hpO)
  obtain ⟨W₀, hpW, hW₀, W₁, hqW, hW₁, hdisj⟩ := exists_open_nhds_disjoint_closure hpq
  have hne0 : (F ⊓ 𝓟 {n | y n ∈ W₀}).NeBot := by
    rw [← frequently_iff_neBot]
    exact (mapClusterPt_iff_frequently.1 hp) W₀ (hW₀.mem_nhds hpW)
  have hne1 : (G' ⊓ 𝓟 {n | y n ∈ W₁}).NeBot := by
    rw [← frequently_iff_neBot]
    exact (mapClusterPt_iff_frequently.1 hq) W₁ (hW₁.mem_nhds hqW)
  refine ⟨fun j => bif j then G' ⊓ 𝓟 {n | y n ∈ W₁} else F ⊓ 𝓟 {n | y n ∈ W₀}, ?_,
    fun j => bif j then W₁ else W₀, ?_, ?_⟩
  · intro j
    cases j
    · exact ⟨inf_le_left, hne0, show (F ⊓ 𝓟 _).IsCountablyGenerated from inferInstance⟩
    · exact ⟨inf_le_left.trans inf_le_left, hne1,
        show (F ⊓ 𝓟 _ ⊓ 𝓟 _).IsCountablyGenerated from inferInstance⟩
  · intro i j hij
    cases i <;> cases j <;> simp_all [hdisj.symm]
  · intro j
    cases j
    · exact mem_inf_of_right (mem_principal_self _)
    · exact mem_inf_of_right (mem_principal_self _)

/-- Countably generated proper filters on `ℕ` finer than `atTop`. -/
private abbrev Node : Type := {F : Filter ℕ // F.NeBot ∧ F.IsCountablyGenerated ∧ F ≤ atTop}

/-- In a regular Hausdorff countably compact space without nontrivial convergent sequences, every
injective sequence has at least continuum many cluster points. -/
theorem continuum_le_mk_clusterPts
    (hconv : ∀ (s : ℕ → X) (x : X), Tendsto s atTop (𝓝 x) → ∀ᶠ n in atTop, s n = x)
    {y : ℕ → X} (hy : Function.Injective y) :
    𝔠 ≤ #{a : X | MapClusterPt a atTop y} := by
  classical
  have hsplit : ∀ F : Node, ∃ G : Bool → Node, (∀ j, (G j).val ≤ F.val) ∧
      ∃ W : Bool → Set X, (∀ i j, i ≠ j → Disjoint (closure (W i)) (closure (W j))) ∧
        ∀ j, ∀ᶠ n in (G j).val, y n ∈ W j := by
    rintro ⟨F, hF1, hF2, hF3⟩
    obtain ⟨G, hG, W, hW, hGW⟩ := exists_split hconv hy F hF3
    refine ⟨fun j => ⟨G j, ?_, ?_, ?_⟩, fun j => ?_, W, hW, hGW⟩
    exacts [(hG j).2.1, (hG j).2.2, (hG j).1.trans hF3, (hG j).1]
  choose child hchild W hW hchildW using hsplit
  let root : Node := ⟨atTop, inferInstance, inferInstance, le_rfl⟩
  let filt : (ℕ → Bool) → ℕ → Node := fun f k => Nat.rec root (fun i N => child N (f i)) k
  have filt_zero (f) : filt f 0 = root := rfl
  have filt_succ (f k) : filt f (k + 1) = child (filt f k) (f k) := rfl
  have hanti (f) : Antitone fun k => (filt f k).val :=
    antitone_nat_of_succ_le fun k => by rw [filt_succ]; exact hchild _ _
  let lim : (ℕ → Bool) → Filter ℕ := fun f => ⨅ k, (filt f k).val
  have hlimNe (f) : (lim f).NeBot :=
    iInf_neBot_of_directed (hanti f).directed_ge fun k => (filt f k).property.1
  have hlimCG (f) : (lim f).IsCountablyGenerated := by
    have := fun k => (filt f k).property.2.1
    exact Filter.iInf.isCountablyGenerated _
  have hex (f) : ∃ a, MapClusterPt a (lim f) y := by
    have := hlimNe f; have := hlimCG f
    obtain ⟨a, -, ha⟩ :=
      CountablyCompactSpace.isCountablyCompact_univ (f := map y (lim f))
        (le_principal_iff.2 univ_mem)
    exact ⟨a, ha⟩
  choose pt hpt using hex
  have hmem (f k) : pt f ∈ closure (W (filt f k) (f k)) := by
    refine (hpt f).mem_closure_of_mem _ (mem_map.2 ?_)
    have : lim f ≤ (filt f (k + 1)).val := iInf_le (fun i => (filt f i).val) (k + 1)
    exact this (by rw [filt_succ]; exact hchildW _ _)
  let e : (ℕ → Bool) → {a : X | MapClusterPt a atTop y} := fun f =>
    ⟨pt f, (hpt f).mono (iInf_le _ 0)⟩
  have he : Function.Injective e := by
    intro f g hfg
    have hfg' : pt f = pt g := congrArg Subtype.val hfg
    by_contra hne
    have hex : ∃ k, f k ≠ g k := by
      by_contra! h
      exact hne (funext h)
    let k := Nat.find hex
    have hk : f k ≠ g k := Nat.find_spec hex
    have hlt : ∀ i < k, f i = g i := fun i hi => by
      by_contra h; exact Nat.find_min hex hi h
    have hagree : ∀ i ≤ k, filt f i = filt g i := by
      intro i
      induction i with
      | zero => intro; rfl
      | succ i ih =>
        intro hi
        rw [filt_succ, filt_succ, ih (by omega), hlt i (by omega)]
    have h1 := hmem f k
    have h2 := hmem g k
    rw [← hagree k le_rfl, ← hfg'] at h2
    exact (hW _ _ _ hk).ne_of_mem h1 h2 rfl
  have hc : 𝔠 = #(ℕ → Bool) := by simp
  rw [hc]
  exact Cardinal.mk_le_of_injective he

end Scheme

/-- In a torsion-free abelian group, the elements having a nonzero integer multiple in a set of
size less than the continuum form a set of size less than the continuum. -/
theorem mk_setOf_exists_zsmul_mem_lt {H : Type} [AddCommGroup H]
    (htf : ∀ (n : ℤ) (a b : H), n ≠ 0 → n • a = n • b → a = b)
    {K : Set H} (hK : #K < 𝔠) : #{a : H | ∃ n : ℤ, n ≠ 0 ∧ n • a ∈ K} < 𝔠 := by
  classical
  let T := {a : H | ∃ n : ℤ, n ≠ 0 ∧ n • a ∈ K}
  let g : T → ℤ × K := fun a =>
    (a.property.choose, ⟨a.property.choose • a.val, a.property.choose_spec.2⟩)
  have hg : Function.Injective g := by
    rintro ⟨a, ha⟩ ⟨b, hb⟩ h
    simp only [g, Prod.mk.injEq, Subtype.mk.injEq] at h
    obtain ⟨h1, h2⟩ := h
    rw [h1] at h2
    exact Subtype.ext (htf _ a b hb.choose_spec.1 h2)
  calc #T ≤ #(ℤ × K) := Cardinal.mk_le_of_injective hg
    _ = ℵ₀ * #K := by simp [Cardinal.mk_prod]
    _ < 𝔠 := Cardinal.mul_lt_of_lt Cardinal.aleph0_le_continuum Cardinal.aleph0_lt_continuum hK

/-- In a Hausdorff countably compact torsion-free abelian topological group without nontrivial
convergent sequences, every injective sequence has a cluster point no nonzero multiple of which
lies in a given set of size less than the continuum. -/
theorem exists_clusterPt_not_zsmul_mem {H : Type} [AddCommGroup H] [TopologicalSpace H]
    [IsTopologicalAddGroup H] [T2Space H] [CountablyCompactSpace H]
    (hconv : ∀ (s : ℕ → H) (x : H), Tendsto s atTop (𝓝 x) → ∀ᶠ n in atTop, s n = x)
    (htf : ∀ (n : ℤ) (a b : H), n ≠ 0 → n • a = n • b → a = b)
    {y : ℕ → H} (hy : Function.Injective y) {K : Set H} (hK : #K < 𝔠) :
    ∃ a, MapClusterPt a atTop y ∧ ∀ n : ℤ, n ≠ 0 → n • a ∉ K := by
  have h1 := continuum_le_mk_clusterPts hconv hy
  have h2 := mk_setOf_exists_zsmul_mem_lt htf hK
  have hns : ¬ {a : H | MapClusterPt a atTop y} ⊆ {a : H | ∃ n : ℤ, n ≠ 0 ∧ n • a ∈ K} :=
    fun hs => (h1.trans (Cardinal.mk_le_mk_of_subset hs)).not_gt h2
  obtain ⟨a, ha, hna⟩ := Set.not_subset.1 hns
  exact ⟨a, ha, fun n hn hnK => hna ⟨n, hn, hnK⟩⟩

end TopologyByExample.Tomita
