/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaProductsNoethTowerBlocks
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The ordinal rows have α₄ and fail α₃

Given infinitely many different blocks through one point, keep
infinitely many avoiding one name of that point. A positive stage
supplies a new block through the point that catches a diagonal.
The blocks bearing one name at a single stage obstruct α₃.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.NoethTower

open MADSlicing

private theorem many_avoiding {I : Set Key} {x : Node} (hi : I.Infinite)
    (h : ∀ i ∈ I, x ∈ body i) :
    ∃ b : Bool, {i ∈ I | colour i ≠ name i.1 x b}.Infinite := by
  by_contra hn
  have hf (b : Bool) : {i ∈ I | colour i ≠ name i.1 x b}.Finite :=
    not_infinite.mp fun hh ↦ hn ⟨b, hh⟩
  refine hi (((hf false).union (hf true)).subset ?_)
  intro i hi'
  by_cases he : colour i = name i.1 x false
  · exact .inr ⟨hi', fun h' ↦ names_differ (body_allowed i (h _ hi')) (he.symm.trans h')⟩
  exact .inl ⟨hi', he⟩

private theorem fresh {s : ℕ → Set Node} {x : Node} {d : ℕ → Key}
    (hx : ∀ n, x ∈ body (d n)) (hs : ∀ n, (s n ∩ body (d n)).Infinite)
    (hd : (range d).Infinite) :
    ∃ i : Key, x ∈ body i ∧ ((⋃ n, s n) ∩ body i).Infinite ∧
      {n | (s n ∩ body i).Nonempty}.Infinite := by
  have han : ∀ i ∈ range d, x ∈ body i := by
    rintro _ ⟨n, rfl⟩
    exact hx n
  obtain ⟨b, hb⟩ := many_avoiding hd han
  let L := {i ∈ range d | colour i ≠ name i.1 x b}
  let U := ⋃ n ∈ {k | d k ∈ L}, s n ∩ body (d n)
  have ht (i : Key) (hi : i ∈ L) : (U ∩ body i).Infinite := by
    obtain ⟨n, rfl⟩ := hi.1
    refine (hs n).mono ?_
    exact fun _ hz ↦ ⟨mem_iUnion₂.mpr ⟨n, hi, hz⟩, hz.2⟩
  obtain ⟨p, hp, hx'⟩ := concentrate hb ht
  obtain ⟨i, he, hi, hu⟩ := named_hit hp (hx' x (fun j hj ↦ han _ hj.1)) b
  refine ⟨i, hi, hu.mono ?_, fun hf ↦ hu ?_⟩
  · rintro z ⟨hz, hz'⟩
    obtain ⟨n, -, hn⟩ := mem_iUnion₂.mp hz
    exact ⟨mem_iUnion.mpr ⟨n, hn.1⟩, hz'⟩
  have hk : {n | (s n ∩ body i).Nonempty ∧ d n ∈ L}.Finite :=
    hf.subset fun _ h ↦ h.1
  refine (hk.biUnion (t := fun n ↦ body (d n) ∩ body i) fun n hn ↦ body_ad
    (show d n ≠ i from fun e ↦ hn.2.2 (by rw [e, he]))).subset ?_
  rintro z ⟨hz, hzi⟩
  obtain ⟨n, hn, hz'⟩ := mem_iUnion₂.mp hz
  exact mem_iUnion₂.mpr ⟨n, ⟨⟨z, hz'.1, hzi⟩, hn⟩, hz'.2, hzi⟩

/-- A single block catches an infinite subset meeting infinitely many rows. -/
theorem assemble {s : ℕ → Set Node} {x : Node} {d : ℕ → Key}
    (hx : ∀ n, x ∈ body (d n)) (hs : ∀ n, (s n ∩ body (d n)).Infinite) :
    ∃ i : Key, x ∈ body i ∧ ((⋃ n, s n) ∩ body i).Infinite ∧
      {n | (s n ∩ body i).Nonempty}.Infinite := by
  by_cases hd : (range d).Infinite
  · exact fresh hx hs hd
  by_contra hn
  have hf (i : Key) (hi : i ∈ range d) : {n | d n = i}.Finite := by
    obtain ⟨n, rfl⟩ := hi
    by_contra h
    refine hn ⟨d n, hx n, (hs n).mono (inter_subset_inter (subset_iUnion s n) Subset.rfl),
      (show {k | d k = d n}.Infinite from h).mono ?_⟩
    intro k hk
    exact (show d k = d n from hk) ▸ (hs k).nonempty
  apply infinite_univ (α := ℕ)
  exact ((not_infinite.mp hd).biUnion hf).subset fun n _ ↦
    mem_iUnion₂.mpr ⟨d n, mem_range_self _, rfl⟩

theorem limit_in {z : Point} {S : Set Point} {i : Key} (hs : Converges z S)
    (hi : (cell ⁻¹' S ∩ body i).Infinite) : z ∈ piece (.inl i) := by
  by_contra hn
  apply trace_infinite.mpr hi
  have hf := hs _ ((presentation.closed (.inl i)).isOpen_compl.mem_nhds hn)
  exact hf.subset fun _ hx ↦ ⟨hx.1, fun h ↦ h hx.2⟩

/-- The ordinal rows have α₄, even though the endpoint is not
sequentially accessible from the rows. -/
theorem four : Space .four Point := by
  constructor
  intro z s hs _
  choose d hd using fun n ↦ hits (hs n).2.1
  have hz (n : ℕ) := limit_in (hs n).2.2 (hd n)
  obtain ⟨x, -, rfl⟩ := hz 0
  have hx (n : ℕ) : x ∈ body (d n) := by
    obtain ⟨y, hy, he⟩ := hz n
    exact cell_inj he ▸ hy
  obtain ⟨i, hi, hu, hm⟩ := assemble (s := fun n ↦ cell ⁻¹' s n) hx hd
  let U := (⋃ n, cell ⁻¹' s n) ∩ body i
  have hc : U.Countable := (body_countable i).mono inter_subset_right
  refine ⟨cell '' U, ?_, hc.image _, hu.image cell_inj.injOn,
    presentation.converges (i := .inl i) (mem_image_of_mem _ hi)
      (image_mono inter_subset_right), hm.mono ?_⟩
  · rintro _ ⟨y, ⟨hy, -⟩, rfl⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hy
    exact mem_iUnion.mpr ⟨n, hn⟩
  rintro n ⟨y, hy, hy'⟩
  exact ⟨cell y, hy, y, ⟨mem_iUnion.mpr ⟨n, hy⟩, hy'⟩, rfl⟩

private theorem next_node (p : Stage) :
    ∃ x ∈ allowed p, p.1 < x.1 ∧ paint x ≠ p.2 := by
  let a : Node := (Order.succ p.1, ∅)
  let b : Node := (Order.succ p.1, {0})
  by_cases h : paint a = p.2
  · refine ⟨b, .inl (le_refl (Order.succ p.1)), Order.lt_succ p.1, fun he ↦ ?_⟩
    have he' : a = b := paint_inj (h.trans he.symm)
    have hx : (∅ : Finset ℕ) = {0} := congrArg Prod.snd he'
    exact (by decide : (∅ : Finset ℕ) ≠ {0}) hx
  exact ⟨a, .inl (le_refl (Order.succ p.1)), Order.lt_succ p.1, h⟩

private theorem misses_next {p : Stage} {x : Node} {S : Set Point}
    (hx : p.1 < x.1) (hpaint : paint x ≠ p.2)
    (hc : Converges (cell x) S) (hp : PositiveAt p (cell ⁻¹' S)) : False := by
  have ha : anchor p.1 ∈ allowed p := allowed_of_le (le_refl p.1)
  obtain ⟨a, he, hi⟩ := (captures hp _ (name_ne p (anchor p.1) false)).nonempty
  have hm := limit_in (i := (p, a)) hc (hi.mono (inter_subset_inter Subset.rfl subset_union_left))
  obtain ⟨y, hy, ey⟩ := hm
  have hxy : x ∈ body (p, a) := cell_inj ey ▸ hy
  have hne : x ≠ anchor p.1 := fun h ↦ hx.ne (congrArg Prod.fst h.symm)
  rcases hxy with h | h | h | h
  · exact hx.not_ge h.1
  · exact hne h
  · have he' : colour (p, a) = name p (anchor p.1) false := he
    exact hne ((show x = named p (colour (p, a)) from h).trans
      (by rw [he', named_name ha]))
  exact hpaint h

/-- The labelled blocks on the first row obstruct α₃. -/
theorem not_three : ¬Space .three Point := by
  intro h
  obtain ⟨p, -, hp⟩ := positive_row (a := ⊥) (S := row ⊥) Subset.rfl
  obtain ⟨x, hx, hx', hc⟩ := next_node p
  let e := (captures hp _ (name_ne p x false)).natEmbedding _
  let d (n : ℕ) : Key := (p, (e n).val)
  let s (n : ℕ) : Set Point := cell '' part (d n)
  have hs (n : ℕ) : (s n).Countable ∧ (s n).Infinite ∧ Converges (cell x) (s n) := by
    have hm : x ∈ body (d n) := mem_body hx (b := false) (e n).property.1
    have hi : (part (d n)).Infinite := (e n).property.2.mono inter_subset_right
    exact ⟨((body_countable (d n)).mono subset_union_left).image _, hi.image cell_inj.injOn,
      presentation.converges (i := .inl (d n)) (mem_image_of_mem _ hm)
        (image_mono subset_union_left)⟩
  obtain ⟨A, -, -, -, hA, hmeet⟩ := h.out (cell x) s hs (by simp)
  apply misses_next hx' hc hA
  have hi : Injective (fun n ↦ (e n).val.val) :=
    fun _ _ he ↦ e.injective (Subtype.ext (Subtype.ext he))
  change {n | (s n ∩ A).Infinite}.Infinite at hmeet
  apply (hmeet.image hi.injOn).mono
  rintro _ ⟨n, hn, rfl⟩
  refine ⟨(e n).val.property.1, ?_⟩
  change (cell ⁻¹' A ∩ part (d n)).Infinite
  rw [inter_comm]
  apply Infinite.of_image cell
  rw [image_inter_preimage]
  exact hn

end TopologyByExample.Alpha.NoethTower
