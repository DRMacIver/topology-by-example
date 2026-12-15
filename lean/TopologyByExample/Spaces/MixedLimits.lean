/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PathDispersion
public import TopologyByExample.Theorems.CWComplexProperties

/-!
# A dispersion point and two kinds of limits

Mixing cofinite and cocountable limits forces certain self-maps to
be constant. The translation maps of an H-space would then give
two different absorbing elements.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample

/-- A point below a dense set of isolated points, with two distinct
limits for each of the two filters. -/
inductive MixedLimits
  | hub
  | dot (i : ℕ ⊕ ℝ)
  | tip (kind label : Bool)

namespace MixedLimits

instance : Nonempty MixedLimits := ⟨hub⟩

instance : Nontrivial MixedLimits := ⟨hub, dot (.inl 0), by simp⟩

instance : TopologicalSpace MixedLimits where
  IsOpen U := (hub ∈ U → ∀ i, dot i ∈ U) ∧
    (∀ b, tip false b ∈ U → {n : ℕ | dot (.inl n) ∉ U}.Finite) ∧
    (∀ b, tip true b ∈ U → {r : ℝ | dot (.inr r) ∉ U}.Countable)
  isOpen_univ := by simp
  isOpen_inter _ _ hu hv := by
    refine ⟨fun h i ↦ ⟨hu.1 h.1 i, hv.1 h.2 i⟩, fun b h ↦ ?_, fun b h ↦ ?_⟩
    · apply ((hu.2.1 b h.1).union (hv.2.1 b h.2)).subset
      intro n hn
      exact not_and_or.mp hn
    · apply ((hu.2.2 b h.1).union (hv.2.2 b h.2)).mono
      intro r hr
      exact not_and_or.mp hr
  isOpen_sUnion _ hs := by
    refine ⟨?_, ?_, ?_⟩
    · rintro ⟨U, hu, hh⟩ i
      exact ⟨U, hu, (hs U hu).1 hh i⟩
    · rintro b ⟨U, hu, hh⟩
      exact ((hs U hu).2.1 b hh).subset fun _ h hn ↦ h ⟨U, hu, hn⟩
    · rintro b ⟨U, hu, hh⟩
      refine Set.Countable.mono ?_ ((hs U hu).2.2 b hh)
      exact fun _ h hn ↦ h ⟨U, hu, hn⟩

private theorem closed_tip (a b : Bool) : IsClosed ({tip a b} : Set MixedLimits) := by
  apply isOpen_compl_iff.mp
  exact ⟨by simp, by simp, by simp⟩

private theorem open_dot (i : ℕ ⊕ ℝ) : IsOpen ({dot i} : Set MixedLimits) :=
  ⟨by simp, by simp, by simp⟩

private theorem open_without (i : ℕ ⊕ ℝ) :
    IsOpen ({hub, dot i}ᶜ : Set MixedLimits) := by
  cases i <;> exact ⟨by simp, by simp, by simp⟩

private theorem open_no_hub : IsOpen ({hub}ᶜ : Set MixedLimits) :=
  ⟨by simp, by simp, by simp⟩

private theorem open_tip (a b : Bool) : IsOpen (insert (tip a b) (range dot)) :=
  ⟨by simp, by simp, by simp⟩

private theorem dense_dots : DenseRange dot := by
  intro x
  apply mem_closure_iff.mpr
  intro U hu hx
  cases x with
  | hub => exact ⟨_, hu.1 hx (.inl 0), mem_range_self _⟩
  | dot i => exact ⟨_, hx, mem_range_self i⟩
  | tip a b =>
    cases a with
    | false =>
      obtain ⟨n, hn⟩ := (hu.2.1 b hx).exists_notMem
      exact ⟨_, not_not.mp hn, mem_range_self (Sum.inl n)⟩
    | true =>
      obtain ⟨r, hr⟩ : ∃ r : ℝ, dot (.inr r) ∈ U := by
        by_contra! h
        exact not_countable_univ ((hu.2.2 b hx).mono (fun r _ ↦ h r))
      exact ⟨_, hr, mem_range_self (Sum.inr r)⟩

private theorem all_of_closed {S : Set MixedLimits} (hs : IsClosed S)
    (h : ∀ i, dot i ∈ S) : S = univ :=
  eq_univ_of_forall fun x ↦ closure_minimal (range_subset_iff.mpr h) hs (dense_dots x)

private theorem connected : PreconnectedSpace MixedLimits := by
  apply preconnectedSpace_iff_clopen.mpr
  intro S hs
  by_cases h : hub ∈ S
  · exact Or.inr (all_of_closed hs.1 (hs.2.1 h))
  have hc := all_of_closed hs.2.isClosed_compl (hs.1.isOpen_compl.1 h)
  left
  simpa using congrArg (fun s : Set MixedLimits ↦ sᶜ) hc

private theorem deleted : IsTotallyDisconnected ({hub}ᶜ : Set MixedLimits) := by
  intro S hs hc
  by_cases hd : ∃ i, dot i ∈ S
  · obtain ⟨i, hi⟩ := hd
    have hh : S ⊆ {dot i} ∪ ({hub, dot i}ᶜ : Set MixedLimits) := by
      intro x hx
      by_cases he : x = dot i
      · exact .inl he
      exact .inr (fun h ↦ h.elim (hs hx) he)
    have hd : Disjoint ({dot i} : Set MixedLimits) {hub, dot i}ᶜ := by simp
    exact (subsingleton_singleton.anti (hc.subset_left_of_subset_union (open_dot i)
      (open_without i) hd hh ⟨_, hi, rfl⟩))
  push Not at hd
  rintro (_ | i | ⟨a,b⟩) hx y hy
  · exact (hs hx rfl).elim
  · exact (hd i hx).elim
  by_contra he
  have hu : S ⊆ insert (tip a b) (range dot) ∪ ({tip a b}ᶜ : Set MixedLimits) :=
    fun z _ ↦ (eq_or_ne z (tip a b)).imp (fun h ↦ Or.inl h) id
  obtain ⟨z, hz, hz', hn⟩ := hc _ _ (open_tip a b) (closed_tip a b).isOpen_compl hu
    ⟨_, hx, mem_insert _ _⟩ ⟨_, hy, Ne.symm he⟩
  rcases hz' with rfl | ⟨i, rfl⟩
  · exact hn rfl
  exact hd i hz

/-- The hub is a dispersion point. -/
theorem dispersion : HasDispersionPoint MixedLimits := by
  have := connected
  exact ⟨hub, deleted⟩

/-- A path ending at any of the four limit points is constant. -/
theorem isolated_path (a b : Bool) (f : I → MixedLimits) (hf : Continuous f)
    (he : f 1 = tip a b) : ∀ t, f t = tip a b := by
  let : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  let S := f ⁻¹' {tip a b}
  have hs : IsOpen S := by
    apply isOpen_iff_mem_nhds.mpr
    intro t ht
    have ht' : f t = tip a b := ht
    obtain ⟨V, hv, ho, hm, hc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
      (inferInstance : LocallyConnectedSpace I) t _
      ((open_no_hub.preimage hf).mem_nhds (show f t ≠ hub by simp [ht']))
    have hsub := deleted (f '' V) (image_subset_iff.mpr hv)
      (hc.isPreconnected.image f hf.continuousOn)
    exact Filter.mem_of_superset (ho.mem_nhds hm) fun x hx ↦
      (hsub (mem_image_of_mem f hx) (mem_image_of_mem f hm)).trans ht'
  have hall : S = univ := IsClopen.eq_univ ⟨(closed_tip a b).preimage hf, hs⟩ ⟨1, he⟩
  intro t
  exact show t ∈ S from hall ▸ mem_univ t


private theorem const_of_hub {f : MixedLimits → MixedLimits} (hf : Continuous f)
    {a b : Bool} (h : f hub = tip a b) : ∀ x, f x = tip a b := by
  have he (i) : f (dot i) = tip a b := by
    have hm (U : Set MixedLimits) (hu : IsOpen U) (ht : tip a b ∈ U) : f (dot i) ∈ U :=
      (hu.preimage hf).1 (show f hub ∈ U from h.symm ▸ ht) i
    rcases hm _ (open_tip a b) (mem_insert _ _) with he | ⟨j, hj⟩
    · exact he
    have hn := hm _ (open_without j) (by simp)
    exact (hn (Or.inr hj.symm)).elim
  have hs := all_of_closed ((closed_tip a b).preimage hf) he
  intro x
  exact (show x ∈ f ⁻¹' {tip a b} from hs ▸ mem_univ x)

private theorem const_of_dot {f : MixedLimits → MixedLimits} (hf : Continuous f)
    {i : ℕ ⊕ ℝ} {a b : Bool} (h : f (dot i) = tip a b) : ∀ x, f x = tip a b := by
  apply const_of_hub hf
  by_contra hn
  exact (closed_tip a b).isOpen_compl.preimage hf |>.1 hn i <| h

private theorem large_patch (b : Bool) (B : Set ℝ) (hb : B.Countable) :
    IsOpen (insert (tip true b) ((fun r ↦ dot (.inr r)) '' Bᶜ)) := by
  refine ⟨by simp, by simp, fun _ _ ↦ ?_⟩
  refine Set.Countable.mono ?_ hb
  intro r hr
  exact by_contra fun hn ↦ hr (Or.inr ⟨r, hn, rfl⟩)

private theorem small_patch (b : Bool) (n : ℕ) :
    IsOpen (insert (tip false b) ((fun j ↦ dot (.inl j)) '' {n}ᶜ)) := by
  refine ⟨by simp, fun _ _ ↦ ?_, by simp⟩
  exact (finite_singleton n).subset fun j hj ↦
    by_contra fun hn ↦ hj (Or.inr ⟨j, hn, rfl⟩)

private theorem small_to_large {f : MixedLimits → MixedLimits} (hf : Continuous f)
    {a b : Bool} (h : f (tip false a) = tip true b) : ∀ x, f x = tip true b := by
  let g (r : ℝ) := dot (.inr r)
  let B := g ⁻¹' range (fun n ↦ f (dot (.inl n)))
  have hb : B.Countable := (countable_range _).preimage (show Function.Injective g by
    intro x y he
    simpa [g] using he)
  have ho := (large_patch b B hb).preimage hf
  obtain ⟨n, hn⟩ := (ho.2.1 a (Or.inl h)).exists_notMem
  rcases not_not.mp hn with he | ⟨r, hr, he⟩
  · exact const_of_dot hf he
  exact (hr ⟨n, he.symm⟩).elim

private theorem large_to_small {f : MixedLimits → MixedLimits} (hf : Continuous f)
    {a b : Bool} (h : f (tip true a) = tip false b) : ∀ x, f x = tip false b := by
  let U (n : ℕ) := insert (tip false b) ((fun j ↦ dot (.inl j)) '' {n}ᶜ)
  have hc (n : ℕ) : {r : ℝ | f (dot (.inr r)) ∉ U n}.Countable :=
    ((small_patch b n).preimage hf).2.2 a (Or.inl h)
  obtain ⟨r, hr⟩ : ∃ r : ℝ, ∀ n, f (dot (.inr r)) ∈ U n := by
    by_contra! hn
    apply not_countable_univ (α := ℝ)
    apply (countable_iUnion hc).mono
    intro r _
    obtain ⟨n, h⟩ := hn r
    exact mem_iUnion.mpr ⟨n, h⟩
  apply const_of_dot hf (i := .inr r)
  rcases hr 0 with he | ⟨n, _, hn⟩
  · exact he
  rcases hr n with he | ⟨k, hk, he⟩
  · exact he
  exact (hk (show k = n by simpa using he.trans hn.symm)).elim

/-- Maps between the two kinds of limits are constant. -/
theorem forced (e : MixedLimits) :
    ∃ a : Bool, ∀ b : Bool, ∀ f : MixedLimits → MixedLimits, Continuous f →
      f e = tip a b → ∀ x, f x = tip a b := by
  cases e with
  | hub => exact ⟨false, fun _ _ hf ↦ const_of_hub hf⟩
  | dot i => exact ⟨false, fun _ _ hf ↦ const_of_dot hf⟩
  | tip a b =>
    cases a with
    | false => exact ⟨true, fun _ _ hf ↦ small_to_large hf⟩
    | true => exact ⟨false, fun _ _ hf ↦ large_to_small hf⟩

/-- The two forced values of the multiplication at a single pair of limits disagree. -/
theorem not_hspace : ¬AdmitsHSpaceStructure MixedLimits := by
  rintro ⟨⟨H⟩⟩
  obtain ⟨a, ha⟩ := forced H.e
  let y := tip a false
  let z := tip a true
  have hy : H.hmul (H.e, y) = y :=
    (H.eHmul.map_zero_left y).symm.trans <| isolated_path a false (fun t ↦ H.eHmul (t,y))
      (H.eHmul.continuous.comp (continuous_id.prodMk continuous_const))
      (H.eHmul.map_one_left y) 0
  have hz : H.hmul (z, H.e) = z :=
    (H.hmulE.map_zero_left z).symm.trans <| isolated_path a true (fun t ↦ H.hmulE (t,z))
      (H.hmulE.continuous.comp (continuous_id.prodMk continuous_const))
      (H.hmulE.map_one_left z) 0
  have h1 := ha false (fun x ↦ H.hmul (x,y))
    (H.hmul.continuous.comp (continuous_id.prodMk continuous_const)) hy z
  have h2 := ha true (fun x ↦ H.hmul (z,x))
    (H.hmul.continuous.comp (continuous_const.prodMk continuous_id)) hz y
  exact Bool.false_ne_true (tip.inj (h1.symm.trans h2)).2

end MixedLimits

end TopologyByExample
