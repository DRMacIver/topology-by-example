/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Group.Subgroup
public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.Algebra.Group.Pointwise
import Mathlib.Topology.Separation.Regular

/-!
# Escape times when compact subgroups are totally disconnected

If arbitrarily long multiples of a given word length fit in a fixed compact set,
the limits of words of bounded multiples of that length generate a compact subgroup.
If this subgroup is totally disconnected, such words converge uniformly to the
identity as the generating sets shrink. A first crossing of a clopen partition
would give a limit on both sides of the partition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology Filter
open scoped Pointwise

namespace TopologyByExample.LocalGroup

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]
    {ι : Type*}

omit [Group G] [IsTopologicalGroup G] [T2Space G] in
/-- Limits of compactly bounded families along an ultrafilter. -/
public theorem exists_limit (u : Ultrafilter ι) {K : Set G} (hc : IsCompact K) (f : ι → G)
    (hf : ∀ᶠ i in u, f i ∈ K) : ∃ x ∈ K, Tendsto f u (𝓝 x) :=
  hc.ultrafilter_le_nhds' (u.map f) hf

private theorem inv_mem_of_compact (S : Submonoid G) (hc : IsCompact (S : Set G))
    {x : G} (hx : x ∈ S) : x⁻¹ ∈ S := by
  let u := Ultrafilter.of (atTop : Filter ℕ)
  obtain ⟨y, _, hy⟩ := exists_limit u hc (fun n : ℕ ↦ x ^ n)
    (Eventually.of_forall fun n ↦ S.pow_mem hx n)
  have hm (n : ℕ) : y * (x ^ (n + 1))⁻¹ ∈ S := by
    apply hc.isClosed.mem_of_tendsto (hy.mul tendsto_const_nhds)
    filter_upwards [(eventually_ge_atTop (n + 1)).filter_mono (Ultrafilter.of_le _)] with m h
    rw [← pow_sub x h]
    exact S.pow_mem hx _
  have hlim := (tendsto_const_nhds (x := y)).mul ((tendsto_const_nhds (x := x)).mul hy).inv
  have h : y * (x * y)⁻¹ ∈ S := by
    apply hc.isClosed.mem_of_tendsto hlim
    exact Eventually.of_forall fun n ↦ by rw [← pow_succ']; exact hm n
  rwa [mul_inv_rev, mul_inv_cancel_left] at h

/-- Limits of words of bounded multiples of the chosen length lie in a compact subgroup. -/
public theorem exists_limit_subgroup (u : Ultrafilter ι) (Q : ι → Set G)
    (h1 : ∀ i, 1 ∈ Q i) (n : ι → ℕ) {K : Set G} (hc : IsCompact K)
    (hb : ∀ m : ℕ, ∀ᶠ i in u, Q i ^ (m * n i) ⊆ K) :
    ∃ H : Subgroup G, IsCompact (H : Set G) ∧ (H : Set G) ⊆ K ∧
      ∀ (f : ι → G) (x : G), Tendsto f u (𝓝 x) →
        (∃ m : ℕ, ∀ᶠ i in u, f i ∈ Q i ^ (m * n i)) → x ∈ H := by
  let S : Submonoid G :=
    { carrier := {x | ∃ f : ι → G, Tendsto f u (𝓝 x) ∧
        ∃ m : ℕ, ∀ᶠ i in u, f i ∈ Q i ^ (m * n i)}
      one_mem' := ⟨fun _ ↦ 1, tendsto_const_nhds, 0,
        Eventually.of_forall fun i ↦ one_mem_pow (h1 i)⟩
      mul_mem' := by
        rintro x y ⟨f, hf, k, hk⟩ ⟨g, hg, l, hl⟩
        refine ⟨_, hf.mul hg, k + l, ?_⟩
        filter_upwards [hk, hl] with i hi hj
        rw [add_mul, pow_add]
        exact mul_mem_mul hi hj }
  have hS : (S : Set G) ⊆ K := by
    rintro x ⟨f, hf, m, hm⟩
    exact hc.isClosed.mem_of_tendsto hf ((hb m).mp <| hm.mono fun i hi h ↦ h hi)
  let T := S.topologicalClosure
  have hT : (T : Set G) ⊆ K := closure_minimal hS hc.isClosed
  have hTc := hc.of_isClosed_subset S.isClosed_topologicalClosure hT
  let H : Subgroup G := { T with inv_mem' := inv_mem_of_compact T hTc }
  exact ⟨H, hTc, hT, fun f x hf hm ↦ Submonoid.le_topologicalClosure S ⟨f, hf, hm⟩⟩

omit [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G] in
private theorem first_exit (Q U : Set G) (hQ : 1 ∈ Q) (hU : 1 ∈ U) (n : ℕ)
    (hn : ¬ Q ^ n ⊆ U) : ∃ p : G × G, p.1 ∈ Q ^ n ∧ p.2 ∈ Q ∧ p.1 ∈ U ∧ p.1 * p.2 ∉ U := by
  induction n with
  | zero =>
    rw [pow_zero] at hn
    exact (hn (singleton_subset_iff.mpr hU)).elim
  | succ n ih =>
    have hsub := pow_subset_pow_right hQ (Nat.le_succ n)
    by_cases h : Q ^ n ⊆ U
    · rw [pow_succ] at hn
      obtain ⟨_, ⟨a, ha, b, hb, rfl⟩, hout⟩ := not_subset.mp hn
      exact ⟨(a, b), hsub ha, hb, h ha, hout⟩
    obtain ⟨p, hp, h'⟩ := ih h
    exact ⟨p, hsub hp, h'⟩

omit [IsTopologicalGroup G] in
private theorem avoid_boundary [LocallyCompactSpace G] (H : Subgroup G)
    (hc : IsCompact (H : Set G)) [TotallyDisconnectedSpace H]
    {U : Set G} (hU : U ∈ 𝓝 (1 : G)) :
    ∃ V : Set G, IsOpen V ∧ 1 ∈ V ∧ V ⊆ U ∧ ∀ x ∈ H, x ∈ closure V → x ∈ V := by
  have : CompactSpace H := isCompact_iff_compactSpace.mp hc
  have hv : (Subtype.val : H → G) ⁻¹' interior U ∈ 𝓝 1 :=
    continuous_subtypeVal.continuousAt (interior_mem_nhds.mpr hU)
  obtain ⟨A, ha, h1, hA⟩ := isTopologicalBasis_isClopen.mem_nhds_iff.mp hv
  obtain ⟨W, ho, hw⟩ := isOpen_induced_iff.mp ha.isOpen
  let C := (Subtype.val : H → G) '' A
  have hC : IsCompact C := ha.isClosed.isCompact.image continuous_subtypeVal
  have hs : C ⊆ W ∩ interior U := by
    rintro _ ⟨z, hz, rfl⟩
    exact ⟨show z ∈ (Subtype.val : H → G) ⁻¹' W by rwa [hw], hA hz⟩
  obtain ⟨V, hov, hV, hcl, _⟩ := exists_open_between_and_isCompact_closure hC
    (ho.inter isOpen_interior) hs
  refine ⟨V, hov, hV ⟨1, h1, rfl⟩, fun _ h ↦ interior_subset (hcl (subset_closure h)).2,
    fun x hx hy ↦ hV ⟨⟨x, hx⟩, ?_, rfl⟩⟩
  rw [← hw]
  exact (hcl hy).1

/-- Suppose every compact subgroup in K is totally disconnected. Words in shrinking generators
converge uniformly to the identity if any fixed multiple of the word length fits in K. -/
public theorem short_words [LocallyCompactSpace G]
    {K : Set G}
    (ht : ∀ H : Subgroup G, IsCompact (H : Set G) → (H : Set G) ⊆ K → TotallyDisconnectedSpace H)
    (u : Ultrafilter ι) (Q : ι → Set G) (h1 : ∀ i, 1 ∈ Q i)
    (hs : ∀ U ∈ 𝓝 (1 : G), ∀ᶠ i in u, Q i ⊆ U)
    (n : ι → ℕ) (hc : IsCompact K)
    (hb : ∀ m : ℕ, ∀ᶠ i in u, Q i ^ (m * n i) ⊆ K) :
    ∀ U ∈ 𝓝 (1 : G), ∀ᶠ i in u, Q i ^ n i ⊆ U := by
  classical
  obtain ⟨H, hH, hsub, hlim⟩ := exists_limit_subgroup u Q h1 n hc hb
  have := ht H hH hsub
  intro U hU
  obtain ⟨V, hov, hV, hvu, hcl⟩ := avoid_boundary H hH hU
  by_contra h
  have hn := Ultrafilter.eventually_not.mpr h
  let p (i : ι) := if h : ¬ Q i ^ n i ⊆ U then
      (first_exit (Q i) V (h1 i) hV (n i) fun hs ↦ h (hs.trans hvu)).choose
    else (1, 1)
  have hp : ∀ᶠ i in u, (p i).1 ∈ Q i ^ n i ∧ (p i).2 ∈ Q i ∧
      (p i).1 ∈ V ∧ (p i).1 * (p i).2 ∉ V := by
    filter_upwards [hn] with i hi
    unfold p
    rw [dite_eq_left hi]
    exact (first_exit (Q i) V (h1 i) hV (n i) fun hs ↦ hi (hs.trans hvu)).choose_spec
  have hbk : ∀ᶠ i in u, Q i ^ n i ⊆ K := by simpa only [one_mul] using hb 1
  obtain ⟨x, _, hx⟩ := exists_limit u hc (fun i ↦ (p i).1)
    ((hp.and hbk).mono fun _ h ↦ h.2 h.1.1)
  have hxH : x ∈ H := hlim _ _ hx ⟨1, by simpa only [one_mul] using hp.mono fun i h ↦ h.1⟩
  have hxV := hcl x hxH (isClosed_closure.mem_of_tendsto hx
    (hp.mono fun _ h ↦ subset_closure h.2.2.1))
  have hq : Tendsto (fun i ↦ (p i).2) u (𝓝 1) := by
    intro W hw
    exact (hp.and (hs W hw)).mono fun _ h ↦ h.2 h.1.2.1
  have hw := hx.mul hq
  rw [mul_one] at hw
  exact (hov.isClosed_compl.mem_of_tendsto hw (hp.mono fun _ h ↦ h.2.2.2)) hxV

end TopologyByExample.LocalGroup
