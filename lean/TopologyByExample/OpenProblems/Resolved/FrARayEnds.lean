/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.RayTuples
public import TopologyByExample.OpenProblems.Resolved.PieceCarrier
import all TopologyByExample.OpenProblems.Resolved.SymmetricCharts
import TopologyByExample.OpenProblems.Resolved.GraphSpaces
import Mathlib.Tactic

/-!
# Ends in the factor of a symmetric product

Let `X` contain a dense open ray, let `n ≥ 3` and let the `n`-th symmetric products of `X` and `Y`
be homeomorphic. The subsets of the ray with `n` elements correspond to an open set `𝒲` of finite
subsets of `Y`. Some point of a member of `𝒲` is not an inner point of an arc (`exists_isEnd`).

For the proof we split one of two given points of a finite set. This gives an injective continuous
map from `ℝⁿ` through each set with `n - 1` elements (`exists_two_pages`). For `n ≥ 4` its image is
not a neighbourhood of this set, as another point could be split. For `n = 3` such a map shows that
the set is not at the boundary.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.SymmetricProducts

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- A continuous family of sets of bounded cardinality. -/
theorem exists_restrict {Z : Type} [TopologicalSpace Z] {k m : ℕ}
    {f : Z → SymmetricProductSpace Y k} (hf : Continuous f) (hm : ∀ z, (pts (f z)).ncard ≤ m) :
    ∃ g : Z → SymmetricProductSpace Y m, Continuous g ∧ ∀ z, pts (g z) = pts (f z) :=
  ⟨fun z ↦ ⟨(f z).val, (f z).property.1, hm z⟩,
    (continuous_subtypeVal.comp hf).subtype_mk _, fun _ ↦ rfl⟩

/-- Splitting one of two given points of a set of `m` points gives an injective continuous map from
`ℝᵐ⁺¹`. -/
theorem exists_two_pages [T1Space Y] {m : ℕ} {J : Fin m → ℝ → Y} (hJ : ∀ i, Continuous (J i))
    (hi : ∀ i, Function.Injective (J i)) (hd : ∀ i k, i ≠ k → Disjoint (range (J i)) (range (J k)))
    {a b : Fin m} (hab : a ≠ b) :
    ∃ g : (Fin (m + 1) → ℝ) → SymmetricProductSpace Y (m + 1), Continuous g ∧
      Function.Injective g ∧ pts (g 0) = range (fun i ↦ J i 0) ∧
      ∀ v i, i ≠ a → i ≠ b → (pts (g v) ∩ range (J i)).Subsingleton := by
  let u : (Fin (m + 1) → ℝ) → Fin (m + 2) → Y := fun v ↦
    Fin.cons (J a (v a.castSucc + max (v (Fin.last m)) 0))
      (Fin.cons (J b (v b.castSucc + max (-v (Fin.last m)) 0)) fun i ↦ J i (v i.castSucc))
  have hu : Continuous u := by
    refine continuous_pi fun i ↦ ?_
    refine Fin.cases ?_ (fun i ↦ Fin.cases ?_ (fun i ↦ ?_) i) i
    · exact (hJ a).comp (by fun_prop)
    · exact (hJ b).comp (by fun_prop)
    · exact (hJ i).comp (by fun_prop)
  have hur : ∀ v, range (u v) = insert (J a (v a.castSucc + max (v (Fin.last m)) 0))
      (insert (J b (v b.castSucc + max (-v (Fin.last m)) 0)) (range fun i ↦ J i (v i.castSucc))) :=
    fun v ↦ by rw [Fin.range_cons, Fin.range_cons]
  have hcard : ∀ v : Fin (m + 1) → ℝ, (range fun i : Fin m ↦
      J i (v i.castSucc)).ncard ≤ m := fun v ↦ by
    rw [← image_univ]
    exact (ncard_image_le finite_univ).trans (by simp)
  obtain ⟨g, hg, hgu⟩ := exists_restrict (m := m + 1) (continuous_tuple.comp hu) fun v ↦ by
    rw [Function.comp_apply, pts_tuple, hur]
    rcases le_total (v (Fin.last m)) 0 with h | h
    · rw [max_eq_right h, add_zero, insert_eq_of_mem (Or.inr ⟨a, rfl⟩)]
      exact (ncard_insert_le _ _).trans (Nat.succ_le_succ (hcard v))
    · rw [max_eq_right (neg_nonpos.2 h), add_zero,
        insert_eq_of_mem (a := J b _) (mem_range_self (f := fun i ↦ J i (v i.castSucc)) b)]
      exact (ncard_insert_le _ _).trans (Nat.succ_le_succ (hcard v))
  have hne : ∀ {i k s t}, J i s = J k t → i = k ∧ s = t := fun {i k s t} h ↦ by
    by_cases hik : i = k
    · subst hik
      exact ⟨rfl, hi i h⟩
    · exact (disjoint_left.1 (hd i k hik) ⟨s, rfl⟩ ⟨t, h.symm⟩).elim
  have hmem : ∀ v i s, J i s ∈ pts (g v) ↔ s = v i.castSucc ∨
      (i = a ∧ s = v a.castSucc + max (v (Fin.last m)) 0) ∨
      (i = b ∧ s = v b.castSucc + max (-v (Fin.last m)) 0) := by
    intro v i s
    rw [hgu, Function.comp_apply, pts_tuple, hur]
    constructor
    · rintro (h | h | ⟨k, h⟩)
      · exact Or.inr (Or.inl (hne h))
      · exact Or.inr (Or.inr (hne h))
      · obtain ⟨rfl, rfl⟩ := hne h
        exact Or.inl rfl
    · rintro (rfl | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
      · exact Or.inr (Or.inr ⟨i, rfl⟩)
      · exact Or.inl rfl
      · exact Or.inr (Or.inl rfl)
  refine ⟨g, hg, ?_, ?_, ?_⟩
  · have hle : ∀ v w, g v = g w → (∀ i : Fin m, w i.castSucc ≤ v i.castSucc) := by
      intro v w h i
      have h1 := (hmem v i _).2 (Or.inl rfl)
      rw [h] at h1
      rcases (hmem w i _).1 h1 with h2 | ⟨rfl, h2⟩ | ⟨rfl, h2⟩
      · exact h2.ge
      · linarith [le_max_right (w (Fin.last m)) 0]
      · linarith [le_max_right (-w (Fin.last m)) 0]
    have hle2 : ∀ v w, g v = g w → max (v (Fin.last m)) 0 ≤ max (w (Fin.last m)) 0 ∧
        max (-v (Fin.last m)) 0 ≤ max (-w (Fin.last m)) 0 := by
      intro v w h
      have hc : ∀ i : Fin m, v i.castSucc = w i.castSucc := fun i ↦
        le_antisymm (hle w v h.symm i) (hle v w h i)
      have h1 := (hmem v a _).2 (Or.inr (Or.inl ⟨rfl, rfl⟩))
      have h2 := (hmem v b _).2 (Or.inr (Or.inr ⟨rfl, rfl⟩))
      rw [h] at h1 h2
      constructor
      · rcases (hmem w a _).1 h1 with h3 | ⟨-, h3⟩ | ⟨h3, -⟩
        · linarith [hc a, le_max_right (w (Fin.last m)) 0]
        · linarith [hc a]
        · exact (hab h3).elim
      · rcases (hmem w b _).1 h2 with h3 | ⟨h3, -⟩ | ⟨-, h3⟩
        · linarith [hc b, le_max_right (-w (Fin.last m)) 0]
        · exact (hab h3.symm).elim
        · linarith [hc b]
    intro v w h
    funext i
    refine Fin.lastCases ?_ (fun i ↦ ?_) i
    · have h1 := hle2 v w h
      have h2 := hle2 w v h.symm
      rcases le_total (v (Fin.last m)) 0 with h3 | h3 <;>
        rcases le_total (w (Fin.last m)) 0 with h4 | h4 <;>
        simp only [h3, h4, max_eq_left, max_eq_right, neg_nonneg, neg_nonpos] at h1 h2 <;>
        linarith
    · exact le_antisymm (hle w v h.symm i) (hle v w h i)
  · rw [hgu, Function.comp_apply, pts_tuple, hur]
    simp only [Pi.zero_apply, neg_zero, max_self, add_zero]
    rw [insert_eq_of_mem (a := J b 0) (mem_range_self (f := fun i ↦ J i 0) b),
      insert_eq_of_mem (mem_range_self (f := fun i ↦ J i 0) a)]
  · rintro v i hia hib _ ⟨hx, s, rfl⟩ _ ⟨hy, t, rfl⟩
    rcases (hmem v i s).1 hx with h | ⟨h, -⟩ | ⟨h, -⟩
    · rcases (hmem v i t).1 hy with h' | ⟨h', -⟩ | ⟨h', -⟩
      · rw [h, h']
      · exact (hia h').elim
      · exact (hib h').elim
    · exact (hia h).elim
    · exact (hib h).elim

/-- Disjoint lines through given points. -/
theorem exists_lines_at [T2Space Y] {m : ℕ} {y : Fin m → Y} (hy : Function.Injective y)
    (h : ∀ i, ¬ IsEnd (y i)) : ∃ J : Fin m → ℝ → Y, (∀ i, Continuous (J i)) ∧
      (∀ i, Function.Injective (J i)) ∧ (∀ i, J i 0 = y i) ∧
      ∀ i k, i ≠ k → Disjoint (range (J i)) (range (J k)) := by
  obtain ⟨U, hU, hUd⟩ := (finite_range y).t2_separation
  have h1 : ∀ i, ∃ J : ℝ → Y, Continuous J ∧ Function.Injective J ∧ J 0 = y i ∧
      range J ⊆ U (y i) := fun i ↦ by
    have h2 := h i
    unfold IsEnd at h2
    push Not at h2
    obtain ⟨J, hJ, hJi, hJ0⟩ := h2
    obtain ⟨K, h3, h4, h5, h6⟩ := exists_shrink hJ hJi 0
      (by rw [hJ0]; exact (hU (y i)).2.mem_nhds (hU _).1)
    exact ⟨K, h3, h4, h5.trans hJ0, h6.trans inter_subset_right⟩
  choose J hJ hJi hJ0 hJU using h1
  exact ⟨J, hJ, hJi, hJ0, fun i k hik ↦ (hUd (mem_range_self i) (mem_range_self k)
    (hy.ne hik)).mono (hJU i) (hJU k)⟩

variable [T2Space X] [T2Space Y] [ConnectedSpace Y] [Nontrivial Y] {m n : ℕ}

/-- For `n ≥ 4` the members of a piece without ends have `n` elements. -/
theorem ncard_eq_of_no_end (hm : 3 ≤ m) {𝒲 : Set (SymmetricProductSpace Y (m + 1))}
    (hW : IsPiece (m + 1) 𝒲) (hno : ∀ y ∈ carrier 𝒲, ¬ IsEnd y)
    {B : SymmetricProductSpace Y (m + 1)} (hB : B ∈ 𝒲) : (pts B).ncard = m + 1 := by
  refine le_antisymm (pts_ncard B) ?_
  by_contra hlt
  have : NeZero m := ⟨by omega⟩
  have hinf : ∀ U : Set Y, IsOpen U → U.Nonempty → U.Infinite := fun U hU ⟨x, hx⟩ ↦
    infinite_of_mem_nhds x (hU.mem_nhds hx)
  -- a set with `m` elements in the piece
  obtain ⟨ι, hι, hιp⟩ := exists_restrict (Y := Y) (m := m + 1)
    (continuous_id (X := SymmetricProductSpace Y m)) fun A ↦ (pts_ncard A).trans (Nat.le_succ m)
  obtain ⟨b, hb⟩ := pts_nonempty B
  let B' : SymmetricProductSpace Y m := ofSet (pts B) (pts_finite B) (pts_nonempty B) (by omega)
  have hB' : ι B' = B := pts_injective (hιp B')
  obtain ⟨y, -, hy, -, hyW⟩ := exists_distinct (A := B') hinf (hW.isOpen.preimage hι)
    (by rw [mem_preimage, hB']; exact hB) hb
  have hyc : ∀ i, y i ∈ carrier 𝒲 := fun i ↦ subset_carrier (A := ι (tuple y)) hyW (by
    rw [hιp]
    exact mem_range_self i)
  obtain ⟨J, hJ, hJi, hJ0, hJd⟩ := exists_lines_at hy fun i ↦ hno _ (hyc i)
  let a : Fin m := ⟨0, by omega⟩
  let b' : Fin m := ⟨1, by omega⟩
  let c : Fin m := ⟨2, by omega⟩
  obtain ⟨g, hg, hgi, hg0, hgc⟩ := exists_two_pages hJ hJi hJd (a := a) (b := b')
    (by simp [a, b'])
  have h0 : g 0 = ι (tuple y) := pts_injective (by
    rw [hg0, hιp]
    simp only [hJ0, id_eq, pts_tuple])
  have h1 := (hW.good _ hyW).range_mem_nhds hg hgi 0 h0
  -- split the third point
  let s : ℝ → SymmetricProductSpace Y (m + 1) := fun t ↦ tuple (Fin.cons (J c t) y)
  have hs : Continuous s := continuous_tuple.comp (continuous_pi fun i ↦ by
    refine Fin.cases ?_ (fun i ↦ ?_) i
    · exact hJ c
    · exact continuous_const)
  have hsp : ∀ t, pts (s t) = insert (J c t) (range y) := fun t ↦ Fin.range_cons ..
  have hs0 : s 0 = ι (tuple y) := pts_injective (by
    rw [hsp, hιp, hJ0]
    exact insert_eq_of_mem (mem_range_self c))
  have h2 : s ⁻¹' range g ∈ 𝓝 0 := hs.continuousAt.preimage_mem_nhds (by rwa [hs0])
  obtain ⟨t, ⟨v, hv⟩, ht⟩ := ((infinite_of_mem_nhds (0 : ℝ) h2).sdiff (finite_singleton 0)).nonempty
  have h3 := hgc v c (by simp [a, c]) (by simp [b', c])
  rw [hv, hsp] at h3
  have h4 := h3 ⟨Or.inl rfl, t, rfl⟩ ⟨Or.inr ⟨c, (hJ0 c).symm⟩, 0, rfl⟩
  exact ht (hJi c h4)

variable {j : Ici (0 : ℝ) → X}

/-- For `n = 3` some set containing the end of the ray does not correspond to a singleton. -/
theorem exists_not_singleton [CompactSpace Y] [MetrizableSpace Y] (hn : n = 3) [NeZero n]
    (hj : IsEmbedding j) (Φ : SymmetricProductSpace X n ≃ₜ SymmetricProductSpace Y n)
    (hW : IsPiece n (Φ '' raySets n j)) :
    ∃ A ∈ raySets n j, j ⟨0, le_refl 0⟩ ∈ pts A ∧ 2 ≤ (pts (Φ A)).ncard := by
  subst hn
  by_contra hcon
  push Not at hcon
  obtain ⟨f₁, hf₁, hf₁r, -⟩ := exists_line (isOpen_Ioo (a := (1 : ℝ)) (b := 2)) (t := 3 / 2)
    (by constructor <;> norm_num)
  obtain ⟨f₂, hf₂, hf₂r, -⟩ := exists_line (isOpen_Ioo (a := (3 : ℝ)) (b := 4)) (t := 7 / 2)
    (by constructor <;> norm_num)
  have h1 : ∀ s, f₁ s ∈ Ioo (1 : ℝ) 2 := fun s ↦ hf₁r (mem_range_self s)
  have h2 : ∀ s, f₂ s ∈ Ioo (3 : ℝ) 4 := fun s ↦ hf₂r (mem_range_self s)
  let v : ℝ × ℝ → Fin 3 → Ici (0 : ℝ) := fun p ↦ ![⟨0, le_refl 0⟩,
    ⟨f₁ p.1, by have := (h1 p.1).1; rw [mem_Ici]; linarith⟩,
    ⟨f₂ p.2, by have := (h2 p.2).1; rw [mem_Ici]; linarith⟩]
  have hv : ∀ p, StrictMono (v p) := by
    intro p
    refine Fin.strictMono_iff_lt_succ.2 fun i ↦ ?_
    fin_cases i
    · change (0 : ℝ) < f₁ p.1
      linarith [(h1 p.1).1]
    · change f₁ p.1 < f₂ p.2
      linarith [(h1 p.1).2, (h2 p.2).1]
  have hvc : Continuous fun p ↦ tuple (j ∘ v p) := by
    refine continuous_tuple.comp (continuous_pi fun i ↦ hj.continuous.comp ?_)
    fin_cases i
    · exact continuous_const
    · exact (hf₁.continuous.comp continuous_fst).subtype_mk _
    · exact (hf₂.continuous.comp continuous_snd).subtype_mk _
  have hvm : ∀ p, tuple (j ∘ v p) ∈ raySets 3 j := fun p ↦ ⟨range_comp_subset_range _ _, by
    rw [pts_tuple, ← Nat.card_coe_set_eq,
      Nat.card_range_of_injective (hj.injective.comp (hv p).injective), Nat.card_fin]⟩
  have hvi : Function.Injective fun p ↦ tuple (j ∘ v p) := by
    intro p p' h
    have h3 : range (j ∘ v p) = range (j ∘ v p') := congrArg pts h
    rw [range_comp, range_comp] at h3
    have h4 : v p = v p' :=
      (hv p).range_inj_of_wellFoundedLT (hv p') |>.1 (hj.injective.image_injective h3)
    refine Prod.ext (hf₁.injective ?_) (hf₂.injective ?_)
    · exact congrArg Subtype.val (congrFun h4 1)
    · exact congrArg Subtype.val (congrFun h4 2)
  have h3 : ∀ p, ∃ z, pts (Φ (tuple (j ∘ v p))) = {z} := fun p ↦ by
    have h4 := hcon _ (hvm p) ⟨0, rfl⟩
    have h5 : 0 < (pts (Φ (tuple (j ∘ v p)))).ncard :=
      (ncard_pos (pts_finite _)).2 (pts_nonempty _)
    exact ncard_eq_one.1 (by omega)
  choose θ hθ using h3
  have hθc : Continuous θ := by
    refine continuous_def.2 fun O hO ↦ ?_
    have h4 : θ ⁻¹' O = (fun p ↦ Φ (tuple (j ∘ v p))) ⁻¹' {B | pts B ⊆ O} := by
      ext p
      change θ p ∈ O ↔ pts (Φ (tuple (j ∘ v p))) ⊆ O
      rw [hθ, singleton_subset_iff]
    rw [h4]
    exact (isOpen_subset hO).preimage (Φ.continuous.comp hvc)
  have hθi : Function.Injective θ := fun p p' h ↦ hvi (Φ.injective (pts_injective (by
    rw [hθ, hθ, h])))
  have h4 : θ (0, 0) ∈ carrier (Φ '' raySets 3 j) :=
    subset_carrier (𝒲 := Φ '' raySets 3 j) (A := Φ (tuple (j ∘ v (0, 0)))) ⟨_, hvm (0, 0), rfl⟩
      (by rw [hθ]; rfl)
  have h5 := ordinary_of_mem_carrier hW h4 (fun s ↦ θ (s, 0)) (hθc.comp (by fun_prop))
    (fun s s' h ↦ congrArg Prod.fst (hθi h)) rfl
  have h6 : Continuous fun t : ℝ ↦ θ (0, t) := hθc.comp (by fun_prop)
  obtain ⟨t, ⟨s, hs⟩, ht⟩ := ((infinite_of_mem_nhds (0 : ℝ)
    (h6.continuousAt.preimage_mem_nhds h5)).sdiff (finite_singleton 0)).nonempty
  exact ht (congrArg Prod.snd (hθi hs)).symm

omit [T2Space Y] [ConnectedSpace Y] [Nontrivial Y] in
/-- No injective continuous map from `ℝⁿ` passes through the set
corresponding to a set which contains the end of the ray. -/
theorem not_through [NeZero n] (hj : IsEmbedding j) (ho : IsOpen (range j))
    (Φ : SymmetricProductSpace X n ≃ₜ SymmetricProductSpace Y n)
    {A : SymmetricProductSpace X n} (hA : A ∈ raySets n j) (h0 : j ⟨0, le_refl 0⟩ ∈ pts A)
    {g : (Fin n → ℝ) → SymmetricProductSpace Y n} (hg : Continuous g)
    (hgi : Function.Injective g) : g 0 ≠ Φ A := fun h ↦
  not_through_end hj ho hA h0 (Φ.symm.continuous.comp hg) (Φ.symm.injective.comp hgi)
    (by rw [Function.comp_apply, h, Φ.symm_apply_apply])

omit [ConnectedSpace Y] [Nontrivial Y] in
/-- If there are no ends, then the set corresponding to a set which contains the end of the ray has
less than `n` elements. -/
public theorem ncard_ne_of_no_end [NeZero n] (hj : IsEmbedding j) (ho : IsOpen (range j))
    (Φ : SymmetricProductSpace X n ≃ₜ SymmetricProductSpace Y n)
    (hno : ∀ y ∈ carrier (Φ '' raySets n j), ¬ IsEnd y)
    {A : SymmetricProductSpace X n} (hA : A ∈ raySets n j) (h0 : j ⟨0, le_refl 0⟩ ∈ pts A) :
    (pts (Φ A)).ncard ≠ n := by
  intro hc
  obtain ⟨y, hy⟩ := exists_range_eq (pts_finite (Φ A)) (pts_nonempty _) (pts_ncard _)
  have hyi : Function.Injective y := by
    rw [← injOn_univ]
    refine injOn_of_ncard_image_eq ?_ finite_univ
    rw [image_univ, hy, hc, ncard_univ, Nat.card_fin]
  obtain ⟨J, hJ, hJi, hJ0, hJd⟩ := exists_lines_at hyi fun i ↦
    hno _ (subset_carrier (𝒲 := Φ '' raySets n j) ⟨A, hA, rfl⟩ (hy ▸ mem_range_self i))
  refine not_through hj ho Φ hA h0 (g := fun v ↦ tuple fun i ↦ J i (v i)) (continuous_tuple.comp
    (continuous_pi fun i ↦ (hJ i).comp (continuous_apply i)))
    (injective_tuple hJi fun i k h ↦ hJd i k h) (pts_injective ?_)
  simp only [pts_tuple, Pi.zero_apply, hJ0, hy]

/-- **Existence of an end**, for `n ≥ 3`. -/
public theorem exists_isEnd [CompactSpace Y] [MetrizableSpace Y] (hn : 3 ≤ n) [NeZero n]
    (hj : IsEmbedding j) (ho : IsOpen (range j)) (hjd : Dense (range j))
    (Φ : SymmetricProductSpace X n ≃ₜ SymmetricProductSpace Y n) :
    ∃ y ∈ carrier (Φ '' raySets n j), IsEnd y := by
  have hW : IsPiece n (Φ '' raySets n j) := (isPiece_raySets hj ho hjd).map Φ
  by_contra hno
  push Not at hno
  have hfull := fun A hA h0 ↦ ncard_ne_of_no_end (A := A) hj ho Φ hno hA h0
  rcases hn.eq_or_lt with h3 | h4
  · obtain ⟨A, hA, h0, hc⟩ := exists_not_singleton h3.symm hj Φ hW
    subst h3
    have hc2 : (pts (Φ A)).ncard ≤ 2 := by
      have h1 := pts_ncard (Φ A)
      have h2 := hfull A hA h0
      omega
    obtain ⟨y, hy⟩ := exists_range_eq (n := 2) (pts_finite (Φ A)) (pts_nonempty _) hc2
    have hyi : Function.Injective y := by
      rw [← injOn_univ]
      refine injOn_of_ncard_image_eq ?_ finite_univ
      rw [image_univ, hy, ncard_univ, Nat.card_fin]
      omega
    obtain ⟨J, hJ, hJi, hJ0, hJd⟩ := exists_lines_at hyi fun i ↦
      hno _ (subset_carrier (𝒲 := Φ '' raySets _ j) ⟨A, hA, rfl⟩ (hy ▸ mem_range_self i))
    obtain ⟨g, hg, hgi, hg0, -⟩ := exists_two_pages hJ hJi hJd (a := 0) (b := 1) (by simp)
    exact not_through hj ho Φ hA h0 hg hgi (pts_injective (by
      rw [hg0, ← hy]
      simp only [hJ0]))
  · obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
    let v : Fin (m + 1) → Ici (0 : ℝ) := fun i ↦ ⟨(i.val : ℝ), Nat.cast_nonneg _⟩
    have hv : Function.Injective v := fun i k h ↦
      Fin.ext (Nat.cast_injective (R := ℝ) (congrArg Subtype.val h))
    have hA : tuple (j ∘ v) ∈ raySets (m + 1) j := ⟨range_comp_subset_range _ _, by
      rw [pts_tuple, ← Nat.card_coe_set_eq,
        Nat.card_range_of_injective (hj.injective.comp hv), Nat.card_fin]⟩
    refine hfull _ hA ⟨0, congrArg j (Subtype.ext (by simp [v]))⟩ ?_
    exact ncard_eq_of_no_end (by omega) hW hno ⟨_, hA, rfl⟩

end TopologyByExample.OpenProblems.Resolved.SymmetricProducts
