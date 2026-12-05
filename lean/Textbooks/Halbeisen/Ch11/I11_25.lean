/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.25: a common Rudin–Keisler upper bound for two free ultrafilters, avoiding P- and Q-points

Item 11.25 gives, for two free ultrafilters on `ω`, a third one lying above both in the Rudin–Keisler
order which fails both the P-point and the Q-point condition. The Lean
statement takes two free ultrafilters `U` and `V` on `ω` (`IsFreeUltrafilter`, the glossary reading of
"ultrafilter `⊆ [ω]^ω`") and asserts the existence of a free ultrafilter `W` with `¬ IsPPointUltrafilter W`,
`¬ IsQPointUltrafilter W`, `RudinKeislerLE U W` and `RudinKeislerLE V W`. The P-point and Q-point notions are
the glossary's ultrafilter notions, which already include freeness; the freeness of `W` is stated explicitly
for clarity.

The proof works on `ω` directly, without a product on `ω × ω`. The ultrafilter `W` is the iterated
product `U ⊗ V`: a set `x ⊆ ω` lies in `W` exactly when `{a | {b | ⟨a, b⟩ ∈ x} ∈ V} ∈ U`, where `⟨a, b⟩`
is the Cantor pairing. The two projections of `W` along the unpairing function are `U` and `V`, which
gives the Rudin–Keisler bounds. Neither the P-point nor the Q-point condition holds: the partition of `ω`
into the sets with a fixed first coordinate witnesses the failure of the P-point condition, and the partition
into the sets with a fixed maximal coordinate, which are finite, witnesses the failure of the Q-point
condition, since two distinct first coordinates of members of `W` can be paired with a common large second
coordinate.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- The iterated product of two ultrafilters on `ω`, transported to `ω` by the Cantor pairing: a set `x` is
in the product exactly when the set of `a` whose `a`-section of `x` lies in `V` belongs to `U`. -/
private def pairProd (U V : Ultrafilter ℕ) : Ultrafilter ℕ :=
  U.bind fun a => V.map (Nat.pair a)

/-- The membership criterion for the iterated product. -/
private theorem mem_pairProd_iff (U V : Ultrafilter ℕ) (x : Set ℕ) :
    x ∈ pairProd U V ↔ {a | Nat.pair a ⁻¹' x ∈ V} ∈ U := Iff.rfl

/-- A free ultrafilter contains no finite set. -/
private theorem finite_notMem_of_free {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U) {s : Set ℕ}
    (hs : s.Finite) : s ∉ U :=
  fun h => ((isFreeFilter_iff _).1 hU).1 s h hs

/-- A free ultrafilter contains every set with finite complement. -/
private theorem mem_of_compl_finite_of_free {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U) {s : Set ℕ}
    (hs : sᶜ.Finite) : s ∈ U :=
  ((isFreeFilter_iff _).1 hU).2 s hs

/-- Members of a free ultrafilter are infinite. -/
private theorem infinite_of_mem_of_free {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U) {s : Set ℕ}
    (hs : s ∈ U) : s.Infinite :=
  ((isFreeFilter_iff _).1 hU).1 s hs

/-- The Cantor pairing is injective in its second argument. -/
private theorem pair_right_injective (a : ℕ) : Function.Injective (Nat.pair a) :=
  fun _ _ h => (Nat.pair_eq_pair.1 h).2

/-- The product of two free ultrafilters is a free ultrafilter. -/
private theorem pairProd_isFree (U V : Ultrafilter ℕ) (hV : IsFreeUltrafilter V) :
    IsFreeUltrafilter (pairProd U V) := by
  unfold IsFreeUltrafilter
  rw [isFreeFilter_iff]
  refine ⟨fun x hx hfin => ?_, fun s hs => ?_⟩
  · obtain ⟨a, ha⟩ := Filter.nonempty_of_mem ((mem_pairProd_iff U V x).1 hx)
    exact finite_notMem_of_free hV (hfin.preimage (pair_right_injective a).injOn) ha
  · refine (mem_pairProd_iff U V s).2 ?_
    refine Filter.univ_mem' fun a => ?_
    show Nat.pair a ⁻¹' s ∈ V
    apply mem_of_compl_finite_of_free hV
    rw [← Set.preimage_compl]
    exact hs.preimage (pair_right_injective a).injOn

/-- The first projection of the product is `U`. -/
private theorem map_fst_pairProd (U V : Ultrafilter ℕ) (hV : IsFreeUltrafilter V) :
    Ultrafilter.map (fun k => (Nat.unpair k).1) (pairProd U V) = U := by
  refine Ultrafilter.ext fun s => ?_
  rw [Ultrafilter.mem_map, mem_pairProd_iff]
  have hset : {a | Nat.pair a ⁻¹' ((fun k => (Nat.unpair k).1) ⁻¹' s) ∈ V} = s := by
    ext a
    by_cases ha : a ∈ s
    · have hpre : Nat.pair a ⁻¹' ((fun k => (Nat.unpair k).1) ⁻¹' s) = univ := by
        ext b
        simp [Nat.unpair_pair, ha]
      show Nat.pair a ⁻¹' ((fun k => (Nat.unpair k).1) ⁻¹' s) ∈ V ↔ a ∈ s
      rw [hpre]
      exact iff_of_true (Filter.univ_mem) ha
    · have hpre : Nat.pair a ⁻¹' ((fun k => (Nat.unpair k).1) ⁻¹' s) = ∅ := by
        ext b
        simp [Nat.unpair_pair, ha]
      show Nat.pair a ⁻¹' ((fun k => (Nat.unpair k).1) ⁻¹' s) ∈ V ↔ a ∈ s
      rw [hpre]
      exact ⟨fun h => (finite_notMem_of_free hV Set.finite_empty h).elim, fun h => (ha h).elim⟩
  rw [hset]

/-- The second projection of the product is `V`. -/
private theorem map_snd_pairProd (U V : Ultrafilter ℕ) (hU : IsFreeUltrafilter U) :
    Ultrafilter.map (fun k => (Nat.unpair k).2) (pairProd U V) = V := by
  refine Ultrafilter.ext fun s => ?_
  rw [Ultrafilter.mem_map, mem_pairProd_iff]
  have hpre : ∀ a, Nat.pair a ⁻¹' ((fun k => (Nat.unpair k).2) ⁻¹' s) = s := fun a => by
    ext b
    simp [Nat.unpair_pair]
  simp only [hpre]
  by_cases hs : s ∈ V
  · exact iff_of_true (Filter.univ_mem' fun a => hs) hs
  · refine ⟨fun h => ?_, fun h => (hs h).elim⟩
    exact (finite_notMem_of_free hU Set.finite_empty
      (Filter.mem_of_superset h (fun a ha => (hs ha).elim))).elim

/-- The row pieces: the set of `k` whose first unpaired coordinate is `n`. -/
private def rowPiece (n : ℕ) : Set ℕ := {k | (Nat.unpair k).1 = n}

/-- The diagonal pieces: the set of `k` whose larger unpaired coordinate is `m`. -/
private def diagPiece (m : ℕ) : Set ℕ := {k | max (Nat.unpair k).1 (Nat.unpair k).2 = m}

private theorem rowPiece_partition : IsIndexedPartition rowPiece := by
  refine ⟨Set.eq_univ_of_forall fun k => Set.mem_iUnion.2 ⟨(Nat.unpair k).1, rfl⟩, ?_⟩
  intro m n hmn
  refine Set.eq_empty_of_forall_notMem fun k hk => ?_
  have h1 : (Nat.unpair k).1 = m := hk.1
  have h2 : (Nat.unpair k).1 = n := hk.2
  exact hmn (h1.symm.trans h2)

private theorem diagPiece_partition : IsIndexedPartition diagPiece := by
  refine ⟨Set.eq_univ_of_forall fun k =>
    Set.mem_iUnion.2 ⟨max (Nat.unpair k).1 (Nat.unpair k).2, rfl⟩, ?_⟩
  intro m n hmn
  refine Set.eq_empty_of_forall_notMem fun k hk => ?_
  have h1 : max (Nat.unpair k).1 (Nat.unpair k).2 = m := hk.1
  have h2 : max (Nat.unpair k).1 (Nat.unpair k).2 = n := hk.2
  exact hmn (h1.symm.trans h2)

private theorem diagPiece_finite (m : ℕ) : (diagPiece m).Finite := by
  refine (((Set.finite_Iic m).prod (Set.finite_Iic m)).image
    (fun p : ℕ × ℕ => Nat.pair p.1 p.2)).subset ?_
  intro k hk
  have hk' : max (Nat.unpair k).1 (Nat.unpair k).2 = m := hk
  refine ⟨Nat.unpair k, ⟨?_, ?_⟩, Nat.pair_unpair k⟩
  · exact Set.mem_Iic.2 (by rw [← hk']; exact le_max_left _ _)
  · exact Set.mem_Iic.2 (by rw [← hk']; exact le_max_right _ _)

/-- The product is not a P-point: no row piece is in it, and no member meets every row piece in a finite
set. -/
private theorem not_pPoint_pairProd (U V : Ultrafilter ℕ) (hU : IsFreeUltrafilter U)
    (hV : IsFreeUltrafilter V) : ¬ IsPPointUltrafilter (pairProd U V) := by
  rintro ⟨-, hP⟩
  rcases hP rowPiece rowPiece_partition with ⟨n, hn, -⟩ | ⟨x, hx, hfin⟩
  · rw [mem_pairProd_iff] at hn
    have hsub : {a | Nat.pair a ⁻¹' rowPiece n ∈ V} ⊆ {n} := by
      intro a ha
      rw [Set.mem_singleton_iff]
      by_contra hne
      have hpre : Nat.pair a ⁻¹' rowPiece n = ∅ := by
        ext b
        simp [rowPiece, Nat.unpair_pair, hne]
      have ha' : Nat.pair a ⁻¹' rowPiece n ∈ V := ha
      rw [hpre] at ha'
      exact finite_notMem_of_free hV Set.finite_empty ha'
    exact finite_notMem_of_free hU (Set.finite_singleton n) (Filter.mem_of_superset hn hsub)
  · rw [mem_pairProd_iff] at hx
    have hempty : {a | Nat.pair a ⁻¹' x ∈ V} ⊆ ∅ := by
      intro a ha
      have hfa : (Nat.pair a ⁻¹' x).Finite := by
        refine ((hfin a).preimage (pair_right_injective a).injOn).subset ?_
        intro b hb
        exact ⟨hb, by simp [rowPiece, Nat.unpair_pair]⟩
      exact (finite_notMem_of_free hV hfa ha).elim
    exact finite_notMem_of_free hU Set.finite_empty (Filter.mem_of_superset hx hempty)

/-- The product is not a Q-point: a member `x` meets each diagonal piece in at most one point is impossible,
since two distinct first coordinates in a member have a common large second coordinate. -/
private theorem not_qPoint_pairProd (U V : Ultrafilter ℕ) (hU : IsFreeUltrafilter U)
    (hV : IsFreeUltrafilter V) : ¬ IsQPointUltrafilter (pairProd U V) := by
  rintro ⟨-, hQ⟩
  obtain ⟨x, hx, hsub⟩ := hQ diagPiece diagPiece_partition diagPiece_finite
  rw [mem_pairProd_iff] at hx
  obtain ⟨a, ha, a', ha', hne⟩ := (infinite_of_mem_of_free hU hx).nontrivial
  have ha1 : Nat.pair a ⁻¹' x ∈ V := ha
  have ha2 : Nat.pair a' ⁻¹' x ∈ V := ha'
  have hcof : (Set.Ici (max a a')) ∈ V := by
    apply mem_of_compl_finite_of_free hV
    rw [Set.compl_Ici]
    exact Set.finite_Iio _
  have hT := Filter.inter_mem (Filter.inter_mem ha1 ha2) hcof
  obtain ⟨b, ⟨⟨hb1, hb2⟩, hb3⟩⟩ := Filter.nonempty_of_mem hT
  have hb3' : max a a' ≤ b := hb3
  have hab : a ≤ b := le_trans (le_max_left a a') hb3'
  have hab' : a' ≤ b := le_trans (le_max_right a a') hb3'
  have hmem1 : Nat.pair a b ∈ x ∩ diagPiece b := by
    refine ⟨hb1, ?_⟩
    show max (Nat.unpair (Nat.pair a b)).1 (Nat.unpair (Nat.pair a b)).2 = b
    rw [Nat.unpair_pair]
    exact max_eq_right hab
  have hmem2 : Nat.pair a' b ∈ x ∩ diagPiece b := by
    refine ⟨hb2, ?_⟩
    show max (Nat.unpair (Nat.pair a' b)).1 (Nat.unpair (Nat.pair a' b)).2 = b
    rw [Nat.unpair_pair]
    exact max_eq_right hab'
  exact hne (Nat.pair_eq_pair.1 (hsub b hmem1 hmem2)).1

/-- Halbeisen 11.25. Given two free ultrafilters `U` and `V` on `ω`, there exist a free ultrafilter `W` on `ω`
that is not a P-point and not a Q-point, with `U` and `V` both Rudin–Keisler reducible to `W`. -/
theorem exists_free_ultrafilter_above_of_neither_p_nor_q_point (U V : Ultrafilter ℕ)
    (hU : IsFreeUltrafilter U) (hV : IsFreeUltrafilter V) :
    ∃ W : Ultrafilter ℕ, IsFreeUltrafilter W ∧ ¬ IsPPointUltrafilter W ∧ ¬ IsQPointUltrafilter W ∧
      RudinKeislerLE U W ∧ RudinKeislerLE V W := by
  refine ⟨pairProd U V, pairProd_isFree U V hV, not_pPoint_pairProd U V hU hV,
    not_qPoint_pairProd U V hU hV, ⟨fun k => (Nat.unpair k).1, (map_fst_pairProd U V hV).symm⟩,
    ⟨fun k => (Nat.unpair k).2, (map_snd_pairProd U V hU).symm⟩⟩

end Halbeisen
