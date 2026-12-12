/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HeIdeal

/-!
# The trace bounds in He's dcpo

The two width exponents at each rational height leave room for passing
to convergent sequences of arrays of finite sets. We put finitely many
entries at each weight, without any compatibility conditions on prefixes.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

namespace TopologyByExample.He

/-- The exponent supplied by the obstruction. -/
def δ : ℝ := 1 / ((obstruction.choose : ℝ) + 1)

theorem δ_pos : 0 < δ := by unfold δ; positivity

/-- A small fixed positive exponent. -/
def ε := δ / 4

theorem ε_pos : 0 < ε := by unfold ε; linarith [δ_pos]

/-- An order embedding choosing two exponents at each height. -/
def pair : (ℚᵒᵈ ×ₗ Bool) ↪o Set.Ioo (2 * ε) δ := by
  have h : 2 * ε < δ := by unfold ε; linarith [δ_pos]
  have : Nontrivial (Set.Ioo (2 * ε) δ) := by
    obtain ⟨a,ha,ha'⟩ := exists_between h
    obtain ⟨b,hb,hb'⟩ := exists_between ha'
    exact ⟨⟨⟨a,ha,ha'⟩,⟨b,ha.trans hb,hb'⟩,fun he ↦ hb.ne (congrArg Subtype.val he)⟩⟩
  have : Countable ℚᵒᵈ := inferInstanceAs (Countable ℚ)
  have : Countable (ℚᵒᵈ ×ₗ Bool) :=
    Function.Injective.countable (f := ofLex) ofLex.injective
  exact Classical.choice (Order.embedding_from_countable_to_dense _ _)

/-- The width for parameter points of height s. -/
def p (s : ℚ) : ℝ := pair (toLex (OrderDual.toDual s,false))

/-- The width bound on full upper cones. -/
def u (s : ℚ) : ℝ := pair (toLex (OrderDual.toDual s,true))

theorem p_low (s : ℚ) : 2 * ε < p s := (pair _).property.1

theorem p_lt (s : ℚ) : p s < u s := by
  apply Subtype.coe_lt_coe.mpr
  apply pair.strictMono
  exact Prod.Lex.right _ (by decide)

theorem u_lt (s : ℚ) : u s < δ := (pair _).property.2

theorem gap {s t : ℚ} (hst : s < t) : u t < p s := by
  apply Subtype.coe_lt_coe.mpr
  apply pair.strictMono
  exact Prod.Lex.left _ _ hst

/-- An entry is indexed by the height, the mask number and the finite alphabet. -/
abbrev Coord := ℚ × ℕ × ℕ

/-- An array of finite subsets. -/
abbrev Data := ∀ i : Coord, Finset (Letter i.2.2)

/-- The width allowed at exponent r and weight m. -/
def width (r : ℝ) (m : ℕ) : ℕ := 2 ^ ⌊r * m⌋₊

theorem width_mono {r s : ℝ} (hrs : r ≤ s) (m : ℕ) : width r m ≤ width s m :=
  Nat.pow_le_pow_right (by decide)
    (Nat.floor_mono (mul_le_mul_of_nonneg_right hrs (Nat.cast_nonneg _)))

theorem width_mul {r s : ℝ} (hr : 0 ≤ r) (hs : 0 ≤ s) (m : ℕ) :
    width r m * width s m ≤ width (r+s) m := by
  unfold width
  rw [← pow_add]
  apply Nat.pow_le_pow_right (by decide)
  apply Nat.le_floor
  rw [Nat.cast_add, add_mul]
  exact add_le_add (Nat.floor_le (mul_nonneg hr (Nat.cast_nonneg _)))
    (Nat.floor_le (mul_nonneg hs (Nat.cast_nonneg _)))


/-- The weight eventually agrees with the alphabet index on each fixed mask. -/
def weight (i : Coord) :=
  max (⌈2 / ε⌉₊ + Encodable.encode (i.1,i.2.1)) i.2.2

theorem finite_weight (n : ℕ) : {i | weight i ≤ n}.Finite := by
  refine Set.Finite.of_injOn (f := fun i : Coord ↦ (Encodable.encode (i.1,i.2.1),i.2.2))
    (t := Iic n ×ˢ Iic n) ?_ ?_ ((finite_Iic _).prod (finite_Iic _))
  · intro i hi
    change weight i ≤ n at hi
    change Encodable.encode (i.1,i.2.1) ≤ n ∧ i.2.2 ≤ n
    exact ⟨(Nat.le_add_left _ _).trans (le_of_max_le_left hi), le_of_max_le_right hi⟩
  · rintro ⟨q,j,k⟩ _ ⟨q',j',k'⟩ _ he
    obtain ⟨he,he'⟩ := Prod.mk.inj he
    obtain ⟨rfl,rfl⟩ := Prod.mk.inj (Encodable.encode_injective he)
    exact congrArg (fun l ↦ (q,j,l)) he'

theorem margin (s : ℚ) (i : Coord) :
    4 * width ε (weight i) ≤ width (p s) (weight i) := by
  have hw : ⌈2 / ε⌉₊ ≤ weight i :=
    (Nat.le_add_right _ _).trans (le_max_left _ _)
  have hle : 2 / ε ≤ (weight i : ℝ) :=
    (Nat.le_ceil _).trans (Nat.cast_le.mpr hw)
  have he : 2 ≤ ⌊ε * (weight i : ℝ)⌋₊ :=
    Nat.le_floor (by simpa [mul_comm] using (div_le_iff₀ ε_pos).mp hle)
  have h4 : 4 ≤ width ε (weight i) := Nat.pow_le_pow_right (n := 2) (by decide) he
  exact (Nat.mul_le_mul_right _ h4).trans ((width_mul ε_pos.le ε_pos.le _).trans
    (width_mono (by linarith [p_low s]) _))

/-- Each rank is labeled by countably many narrow masks. -/
theorem markers : ∃ G : Rank → ℕ → Mask,
    (∀ a j k, (G a j k).card ≤ width ε k) ∧
    ∀ a, ∀ x ∈ family a, ∃ j, Catches (G a j) x := by
  obtain ⟨n,hn⟩ := exists_nat_one_div_lt ε_pos
  choose G hg hc using fun a ↦ small_family a n
  refine ⟨G,fun a j k ↦ (hg a j k).trans ?_,hc⟩
  apply Nat.pow_le_pow_right (by decide)
  apply Nat.le_floor
  have hd : (↑(k / (n+1)) : ℝ) ≤ 1 / (↑n + 1) * ↑k := by
    simpa [div_eq_mul_inv, mul_comm] using
      (Nat.cast_div_le (α := ℝ) (m := k) (n := n+1))
  exact hd.trans (mul_le_mul_of_nonneg_right hn.le (Nat.cast_nonneg _))

/-- Marker at a rank. -/
def Γ := markers.choose

theorem marker_le (a : Rank) (i : Coord) :
    (Γ a i.2.1 i.2.2).card ≤ width ε (weight i) := by
  refine (markers.choose_spec.1 a i.2.1 i.2.2).trans ?_
  exact Nat.pow_le_pow_right (by decide)
    (Nat.floor_mono (mul_le_mul_of_nonneg_left (Nat.cast_le.mpr (le_max_right _ _)) ε_pos.le))

/-- A parameter array is subject to the smaller bound at its height. -/
def Allowed (s : ℚ) (g : Data) := ∀ i, (g i).card ≤ width (p s) (weight i)

private theorem floor_le (k : ℕ) :
    ⌊δ * k⌋₊ ≤ k / (obstruction.choose + 1) := by
  apply (Nat.le_div_iff_mul_le (Nat.succ_pos _)).mpr
  have hh := Nat.floor_le (mul_nonneg δ_pos.le (Nat.cast_nonneg k))
  have hl : (↑⌊δ * k⌋₊ : ℝ) ≤ k / ((obstruction.choose : ℝ) + 1) := by
    simpa [δ, div_eq_mul_inv, mul_comm] using hh
  have hf := (le_div_iff₀ (by positivity : (0:ℝ) < obstruction.choose + 1)).mp hl
  exact_mod_cast hf

/-- If all markers for a rank are contained at a single height in an allowed array,
the rank is below a bound depending only on the array. -/
theorem bound {s : ℚ} {g : Data} (hg : Allowed s g) : ∃ b : Rank,
    ∀ a q, (∀ j k, Γ a j k ⊆ g (q,j,k)) → a < b := by
  let e := Encodable.encode (α := ℚ × ℕ)
  let f := Function.extend e id (fun _ ↦ (0,0))
  let M : ℕ → Mask := fun n k ↦
    if ⌈2 / ε⌉₊ + e (f n) ≤ k then g ((f n).1,(f n).2,k) else ∅
  have hw (n k) : (M n k).card ≤ 2 ^ (k / (obstruction.choose + 1)) := by
    dsimp [M]
    split
    · rename_i hk
      have h := hg ((f n).1,(f n).2,k)
      rw [show weight ((f n).1,(f n).2,k) = k from max_eq_right hk] at h
      exact h.trans ((width_mono ((p_lt s).trans (u_lt s)).le k).trans
        (Nat.pow_le_pow_right (by decide) (floor_le k)))
    · simp
  obtain ⟨b,x,hx,hbad⟩ := obstruction.choose_spec M hw
  refine ⟨b, fun a q ha ↦ ?_⟩
  by_contra! h
  obtain ⟨j,hj⟩ := markers.choose_spec.2 a x (mono_family h hx)
  apply hbad (e (q,j))
  have he : f (e (q,j)) = (q,j) := Encodable.encode_injective.extend_apply _ _ _
  filter_upwards [hj, eventually_ge_atTop (⌈2 / ε⌉₊ + e (q,j))] with k hk hge
  dsimp only [M]
  rw [he, ite_eq_left hge]
  exact ha j k hk

end TopologyByExample.He
