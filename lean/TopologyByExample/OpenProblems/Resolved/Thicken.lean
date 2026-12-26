/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.IndRelation

/-!
# Raising the dimension at every point

Let `X` be a space with a base `B i`, and let `G` be a space with an isolated point `d`. We attach
to `X` a sequence of clopen copies of `G` for each member of the base. A neighbourhood of a point
of `X` contains the points `d` of almost all copies belonging to the sets `B i` in a neighbourhood
in `X`. If the boundary of `d` in `G` has dimension `n - 1`, each point of `X` has dimension at
least `n` in the new space, and the dimension does not become larger than `n` if it was at most `n`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.Thicken

open IndRelation

/-- The points of the new space. -/
inductive Space (X I G : Type) : Type
  /-- The points of `X`. -/
  | old (x : X)
  /-- The points of the copy of `G` with index `(i, j)`. -/
  | new (p : I × ℕ) (g : G)

variable {X I G : Type} [TopologicalSpace X] [TopologicalSpace G]

/-- The topology of the new space, for the base `B` and the isolated point `d`. -/
@[reducible] def topology (B : I → Set X) (d : G) : TopologicalSpace (Space X I G) where
  IsOpen W := IsOpen {x | Space.old x ∈ W} ∧ (∀ p, IsOpen {g | Space.new p g ∈ W}) ∧
    ∀ x, Space.old x ∈ W → ∃ H, IsOpen H ∧ x ∈ H ∧ ∃ k, ∀ i j, k ≤ j → B i ⊆ H →
      Space.new (i, j) d ∈ W
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ isOpen_univ, fun x _ ↦
    ⟨univ, isOpen_univ, mem_univ x, 0, fun _ _ _ _ ↦ mem_univ _⟩⟩
  isOpen_inter := by
    rintro W W' ⟨h1, h2, h3⟩ ⟨h1', h2', h3'⟩
    refine ⟨h1.inter h1', fun p ↦ (h2 p).inter (h2' p), fun x hx ↦ ?_⟩
    obtain ⟨H, hH, hxH, k, hk⟩ := h3 x hx.1
    obtain ⟨H', hH', hxH', k', hk'⟩ := h3' x hx.2
    exact ⟨H ∩ H', hH.inter hH', ⟨hxH, hxH'⟩, max k k', fun i j hj hi ↦
      ⟨hk i j ((le_max_left _ _).trans hj) (hi.trans inter_subset_left),
        hk' i j ((le_max_right _ _).trans hj) (hi.trans inter_subset_right)⟩⟩
  isOpen_sUnion := by
    intro s hs
    refine ⟨?_, fun p ↦ ?_, ?_⟩
    · have : {x : X | Space.old x ∈ ⋃₀ s} = ⋃ W ∈ s, {x : X | (Space.old x : Space X I G) ∈ W} := by
        ext x
        simp only [mem_ofPred_eq, mem_sUnion, mem_iUnion, exists_prop]
      rw [this]
      exact isOpen_biUnion fun W hW ↦ (hs W hW).1
    · have : {g : G | Space.new p g ∈ ⋃₀ s} =
          ⋃ W ∈ s, {g : G | (Space.new p g : Space X I G) ∈ W} := by
        ext x
        simp only [mem_ofPred_eq, mem_sUnion, mem_iUnion, exists_prop]
      rw [this]
      exact isOpen_biUnion fun W hW ↦ (hs W hW).2.1 p
    · rintro x ⟨W, hW, hx⟩
      obtain ⟨H, hH, hxH, k, hk⟩ := (hs W hW).2.2 x hx
      exact ⟨H, hH, hxH, k, fun i j hj hi ↦ ⟨W, hW, hk i j hj hi⟩⟩

/-- The basic neighbourhoods of the points of `X`. -/
def nbhd (B : I → Set X) (d : G) (H : Set X) (k : ℕ) : Set (Space X I G) :=
  {z | match z with
    | .old x => x ∈ H
    | .new p g => g = d ∧ k ≤ p.2 ∧ B p.1 ⊆ H}

/-- A subset of one of the copies. -/
def blk (p : I × ℕ) (P : Set G) : Set (Space X I G) :=
  {z | match z with
    | .old _ => False
    | .new q g => q = p ∧ g ∈ P}

/-- The union of a subset of `X` and of copies of a subset of `G`. -/
def both (Y : Set X) (A : Set G) : Set (Space X I G) :=
  {z | match z with
    | .old x => x ∈ Y
    | .new _ g => g ∈ A}

variable {B : I → Set X} {d : G}

theorem isOpen_nbhd (hd : IsOpen {d}) {H : Set X} (hH : IsOpen H) (k : ℕ) :
    IsOpen[topology B d] (nbhd B d H k) := by
  refine ⟨hH, fun p ↦ ?_, fun x hx ↦ ⟨H, hH, hx, k, fun i j hj hi ↦ ⟨rfl, hj, hi⟩⟩⟩
  by_cases h : k ≤ p.2 ∧ B p.1 ⊆ H
  · convert hd using 1
    ext g
    exact ⟨fun hg ↦ hg.1, fun hg ↦ ⟨hg, h⟩⟩
  · convert isOpen_empty using 1
    ext g
    exact ⟨fun hg ↦ h hg.2, fun hg ↦ hg.elim⟩

theorem isOpen_blk (p : I × ℕ) {P : Set G} (hP : IsOpen P) :
    IsOpen[topology B d] (blk p P) := by
  refine ⟨?_, fun q ↦ ?_, fun x hx ↦ hx.elim⟩
  · convert isOpen_empty using 1
    ext x
    exact ⟨fun hx ↦ hx.elim, fun hx ↦ hx.elim⟩
  · by_cases h : q = p
    · convert hP using 1
      ext g
      exact ⟨fun hg ↦ hg.2, fun hg ↦ ⟨h, hg⟩⟩
    · convert isOpen_empty using 1
      ext g
      exact ⟨fun hg ↦ h hg.1, fun hg ↦ hg.elim⟩

theorem isOpen_compl_blk (p : I × ℕ) : IsOpen[topology B d] (blk p univ)ᶜ := by
  refine ⟨?_, fun q ↦ ?_, fun x _ ↦ ⟨univ, isOpen_univ, mem_univ x, p.2 + 1, ?_⟩⟩
  · convert isOpen_univ using 1
    ext x
    exact ⟨fun _ ↦ trivial, fun _ h ↦ h⟩
  · by_cases h : q = p
    · convert isOpen_empty using 1
      ext g
      exact ⟨fun hg ↦ hg ⟨h, trivial⟩, fun hg ↦ hg.elim⟩
    · convert isOpen_univ using 1
      ext g
      exact ⟨fun _ ↦ trivial, fun _ hg ↦ h hg.1⟩
  · rintro i j hj - ⟨h, -⟩
    have : j = p.2 := congrArg Prod.snd h
    omega

theorem isInducing_new (p : I × ℕ) :
    @IsInducing _ _ _ (topology B d) (Space.new p : G → Space X I G) := by
  let _ := topology B d
  refine ⟨?_⟩
  ext P
  constructor
  · intro hP
    refine isOpen_induced_iff.2 ⟨blk p P, isOpen_blk p hP, ?_⟩
    ext g
    exact ⟨fun h ↦ h.2, fun h ↦ ⟨rfl, h⟩⟩
  · intro hP
    obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.1 hP
    exact hW.2.1 p

theorem isInducing_old (hd : IsOpen {d}) :
    @IsInducing _ _ _ (topology B d) (Space.old : X → Space X I G) := by
  let _ := topology B d
  refine ⟨?_⟩
  ext H
  constructor
  · exact fun hH ↦ isOpen_induced_iff.2 ⟨nbhd B d H 0, isOpen_nbhd hd hH 0, rfl⟩
  · intro hH
    obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.1 hH
    exact hW.1

/-- The neighbourhoods of a point of `X` contain basic neighbourhoods. -/
theorem exists_nbhd {W : Set (Space X I G)} (hW : IsOpen[topology B d] W) {x : X}
    (hx : Space.old x ∈ W) : ∃ H, IsOpen H ∧ x ∈ H ∧ ∃ k, ∀ H' ⊆ H, nbhd B d H' k ⊆ W := by
  obtain ⟨H, hH, hxH, k, hk⟩ := hW.2.2 x hx
  refine ⟨H ∩ {x | Space.old x ∈ W}, hH.inter hW.1, ⟨hxH, hx⟩, k, fun H' hH' ↦ ?_⟩
  rintro (y | ⟨⟨i, j⟩, g⟩) hy
  · exact (hH' hy).2
  · obtain ⟨rfl, hj, hi⟩ := hy
    exact hk i j hj (hi.trans (hH'.trans inter_subset_left))

/-- The boundary of a basic neighbourhood in a set which contains none of the isolated points. -/
theorem bd_nbhd (hd : IsOpen {d}) {Y : Set X} {A : Set G} (hA : d ∉ A) (H : Set X) (k : ℕ) :
    @bd _ (topology B d) (both Y A) (nbhd B d H k) ⊆ both (bd Y H) ∅ := by
  let _ := topology B d
  rintro (y | ⟨p, g⟩) ⟨⟨hz, hcl⟩, hn⟩
  · refine ⟨⟨hz, mem_closure_iff.2 fun O hO hy ↦ ?_⟩, hn⟩
    obtain ⟨w | ⟨q, a⟩, hw, hw', hw''⟩ := mem_closure_iff.1 hcl _ (isOpen_nbhd hd hO 0) hy
    · exact ⟨w, hw, hw', hw''⟩
    · exact (hA (hw.1 ▸ hw')).elim
  · obtain ⟨w | ⟨q, a⟩, hw, hw', hw''⟩ := mem_closure_iff.1 hcl _
      (isOpen_blk p isOpen_univ) ⟨rfl, trivial⟩
    · exact hw.elim
    · exact (hA (hw''.1 ▸ hw')).elim

/-- The boundary of a subset of one of the copies. -/
theorem bd_blk (Y : Set X) (A P : Set G) (p : I × ℕ) :
    @bd _ (topology B d) (both Y A) (blk p P) ⊆ both ∅ (bd A P) := by
  let _ := topology B d
  have hsub : both Y A ∩ blk p P ⊆ (blk p univ : Set (Space X I G)) := by
    rintro (y | ⟨q, g⟩) ⟨-, hz⟩
    · exact hz.elim
    · exact ⟨hz.1, trivial⟩
  have hcl' := closure_minimal hsub (isOpen_compl_iff.1 (isOpen_compl_blk (B := B) (d := d) p))
  rintro (y | ⟨q, g⟩) ⟨⟨hz, hcl⟩, hn⟩
  · exact (hcl' hcl).elim
  · obtain ⟨rfl, -⟩ := hcl' hcl
    refine ⟨⟨hz, mem_closure_iff.2 fun O hO hg ↦ ?_⟩, fun h ↦ hn ⟨rfl, h⟩⟩
    obtain ⟨w | ⟨q', a⟩, hw, hw', hw''⟩ := mem_closure_iff.1 hcl _ (isOpen_blk q hO) ⟨rfl, hg⟩
    · exact hw.elim
    · exact ⟨a, hw.2, hw', hw''.2⟩

theorem D_both (hd : IsOpen {d}) : ∀ (β : Ordinal.{0}) {Y : Set X} {A : Set G}, d ∉ A →
    D β Y → D β A → @D _ (topology B d) β (both Y A) := by
  let _ := topology B d
  intro β
  induction β using WellFoundedLT.induction with
  | ind β ih =>
    intro Y A hA hY hA'
    refine D_iff.2 ?_
    rintro (y | ⟨p, g⟩) hy U hU hyU
    · obtain ⟨H, hH, hyH, k, hk⟩ := exists_nbhd hU hyU
      obtain ⟨V, hV, hyV, hVH, γ, hγ, hD⟩ := D_iff.1 hY y hy H hH hyH
      exact ⟨nbhd B d V k, isOpen_nbhd hd hV k, hyV, hk V hVH, γ, hγ,
        (ih γ hγ (notMem_empty d) hD (D_empty γ)).mono (bd_nbhd hd hA V k)⟩
    · obtain ⟨V, hV, hgV, hVU, γ, hγ, hD⟩ := D_iff.1 hA' g hy _ (hU.2.1 p) hyU
      refine ⟨blk p V, isOpen_blk p hV, ⟨rfl, hgV⟩, ?_, γ, hγ,
        (ih γ hγ (A := bd A V) (fun h ↦ hA h.1.1) (D_empty γ) hD).mono (bd_blk Y A V p)⟩
      rintro (z | ⟨q, a⟩) hz
      · exact hz.elim
      · obtain ⟨rfl, ha⟩ := hz
        exact hVU ha

/-- The dimension of the new space. -/
theorem D_univ (hd : IsOpen {d}) (hne : ∀ i, (B i).Nonempty) {n : Ordinal.{0}}
    (hX : D (n + 1) (univ : Set X))
    (hG : D (n + 1) (univ : Set G)) (hG' : D n (closure {d} \ {d})) :
    @D _ (topology B d) (n + 1) univ := by
  let _ := topology B d
  have hlt : n < n + 1 := by
    rw [← Order.succ_eq_add_one]
    exact Order.lt_succ n
  have hbd : ∀ P : Set G, IsOpen P → d ∉ bd univ P := by
    rintro P hP ⟨⟨-, hcl⟩, hn⟩
    obtain ⟨w, rfl, hw⟩ := mem_closure_iff.1 hcl _ hd rfl
    exact hn hw.2
  have huniv : (univ : Set (Space X I G)) = both univ univ := by
    ext (_ | ⟨_, _⟩) <;> exact ⟨fun _ ↦ trivial, fun _ ↦ trivial⟩
  refine D_iff.2 ?_
  rintro (x | ⟨p, g⟩) - U hU hyU
  · obtain ⟨H, hH, hyH, k, hk⟩ := exists_nbhd hU hyU
    obtain ⟨V, hV, hyV, hVH, γ, hγ, hD⟩ := D_iff.1 hX x (mem_univ x) H hH hyH
    rw [← Order.succ_eq_add_one, Order.lt_succ_iff] at hγ
    refine ⟨nbhd B d V k, isOpen_nbhd hd hV k, hyV, hk V hVH, n, hlt,
      (D_both (B := B) (A := closure {d} \ {d}) hd n (fun h ↦ h.2 rfl)
        (hD.mono_index hγ) hG').mono ?_⟩
    rintro (y | ⟨q, a⟩) ⟨⟨-, hcl⟩, hn⟩
    · refine ⟨⟨mem_univ _, mem_closure_iff.2 fun O hO hy ↦ ?_⟩, hn⟩
      obtain ⟨w | ⟨q, a⟩, hw, -, hw'⟩ := mem_closure_iff.1 hcl _ (isOpen_nbhd hd hO 0) hy
      · exact ⟨w, hw, mem_univ _, hw'⟩
      · obtain ⟨w, hw''⟩ := hne q.1
        exact ⟨w, hw.2.2 hw'', mem_univ _, hw'.2.2 hw''⟩
    · have h1 : ∀ O : Set G, IsOpen O → a ∈ O → d ∈ O ∧ Space.new q d ∈ nbhd B d V k := by
        intro O hO ha
        obtain ⟨w | ⟨q', b⟩, hw, -, hw'⟩ := mem_closure_iff.1 hcl _ (isOpen_blk q hO) ⟨rfl, ha⟩
        · exact hw.elim
        · obtain ⟨rfl, hb⟩ := hw
          obtain rfl : b = d := hw'.1
          exact ⟨hb, hw'⟩
      refine ⟨mem_closure_iff.2 fun O hO ha ↦ ⟨d, (h1 O hO ha).1, rfl⟩, ?_⟩
      rintro rfl
      exact hn (h1 univ isOpen_univ trivial).2
  · obtain ⟨V, hV, hgV, hVU, γ, hγ, hD⟩ := D_iff.1 hG g (mem_univ g) _ (hU.2.1 p) hyU
    refine ⟨blk p V, isOpen_blk p hV, ⟨rfl, hgV⟩, ?_, γ, hγ, ?_⟩
    · rintro (z | ⟨q, a⟩) hz
      · exact hz.elim
      · obtain ⟨rfl, ha⟩ := hz
        exact hVU ha
    · rw [huniv]
      exact (D_both (B := B) hd γ (hbd V hV) (D_empty γ) hD).mono (bd_blk univ univ V p)

/-- Every point has at least the prescribed dimension in the new space. -/
theorem not_at {n : Ordinal.{0}} (hd : IsOpen {d})
    (hB : ∀ (x : X) (U : Set X), IsOpen U → x ∈ U → ∃ i, x ∈ B i ∧ B i ⊆ U)
    (hG : ∀ g : G, ¬ At n g univ) (hG' : ∀ γ < n, ¬ D γ (closure {d} \ {d}))
    (z : Space X I G) : ¬ @At _ (topology B d) n z univ := by
  let _ := topology B d
  intro h
  rcases z with x | ⟨p, g⟩
  · obtain ⟨V, hV, hxV, hVU, γ, hγ, hD⟩ := h (nbhd B d univ 0) (isOpen_nbhd hd isOpen_univ 0)
      (mem_univ x)
    obtain ⟨H, hH, hxH, k, hk⟩ := exists_nbhd hV hxV
    obtain ⟨i, -, hiH⟩ := hB x H hH hxH
    have h1 : Space.new (i, k) d ∈ V := hk H subset_rfl ⟨rfl, le_rfl, hiH⟩
    refine hG' γ hγ (D.of_isInducing (isInducing_new (i, k)) γ (fun b hb ↦ ?_) hD)
    refine ⟨⟨mem_univ _, ?_⟩, fun hbV ↦ hb.2 (hVU hbV).1⟩
    refine map_mem_closure (isInducing_new (B := B) (d := d) (i, k)).continuous hb.1 ?_
    rintro _ rfl
    exact ⟨mem_univ _, h1⟩
  · exact hG g (h.of_isInducing (isInducing_new p) (subset_univ _))

theorem t0Space [T0Space X] [T0Space G] (hd : IsOpen {d}) :
    @T0Space _ (topology B d : TopologicalSpace (Space X I G)) := by
  let _ := topology B d
  refine ⟨?_⟩
  rintro (x | ⟨p, g⟩) (y | ⟨q, a⟩) h
  · rw [(isInducing_old hd).inseparable_iff.1 h |>.eq]
  · exact ((h.mem_open_iff (isOpen_blk q isOpen_univ)).2 ⟨rfl, trivial⟩).elim
  · exact ((h.mem_open_iff (isOpen_blk p isOpen_univ)).1 ⟨rfl, trivial⟩).elim
  · obtain ⟨rfl, -⟩ := (h.mem_open_iff (isOpen_blk p isOpen_univ)).1 ⟨rfl, trivial⟩
    rw [(isInducing_new q).inseparable_iff.1 h |>.eq]

theorem topWeight_le [Finite G] {τ : Cardinal.{0}} (hτ : ℵ₀ ≤ τ) (hI : #I ≤ τ)
    (hd : IsOpen {d}) (hB₀ : ∀ i, IsOpen (B i))
    (hB : ∀ (x : X) (U : Set X), IsOpen U → x ∈ U → ∃ i, x ∈ B i ∧ B i ⊆ U) :
    @topWeight _ (topology B d : TopologicalSpace (Space X I G)) ≤ τ := by
  let _ := topology B d
  let f : (I × ℕ) ⊕ ((I × ℕ) × {P : Set G // IsOpen P}) → Set (Space X I G) :=
    Sum.elim (fun p ↦ nbhd B d (B p.1) p.2) fun p ↦ blk p.1 p.2
  have hf : IsTopologicalBasis (range f) := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨p | ⟨p, P⟩, rfl⟩
      · exact isOpen_nbhd hd (hB₀ p.1) p.2
      · exact isOpen_blk p P.property
    · rintro (x | ⟨p, g⟩) W hx hW
      · obtain ⟨H, hH, hxH, k, hk⟩ := exists_nbhd hW hx
        obtain ⟨i, hxi, hiH⟩ := hB x H hH hxH
        exact ⟨_, ⟨.inl (i, k), rfl⟩, hxi, hk _ hiH⟩
      · refine ⟨_, ⟨.inr (p, ⟨_, hW.2.1 p⟩), rfl⟩, ⟨rfl, hx⟩, ?_⟩
        rintro (y | ⟨q, a⟩) hz
        · exact hz.elim
        · obtain ⟨rfl, ha⟩ := hz
          exact ha
  have hp : #(I × ℕ) ≤ τ := by
    rw [Cardinal.mk_prod]
    simp only [Cardinal.lift_id, Cardinal.mk_nat]
    exact (mul_le_mul' hI hτ).trans (Cardinal.mul_eq_self hτ).le
  have hm : #(range f) ∈ {κ : Cardinal.{0} | ∃ B : Set (Set (Space X I G)),
      IsTopologicalBasis B ∧ #B = κ} := ⟨_, hf, rfl⟩
  refine (csInf_le' hm).trans (Cardinal.mk_range_le.trans ?_)
  rw [Cardinal.mk_sum, Cardinal.mk_prod (I × ℕ) {P : Set G // IsOpen P}]
  simp only [Cardinal.lift_id]
  exact Cardinal.add_le_of_le hτ hp ((mul_le_mul' hp
    ((Cardinal.lt_aleph0_of_finite _).le.trans hτ)).trans (Cardinal.mul_eq_self hτ).le)

end TopologyByExample.OpenProblems.Resolved.Thicken
