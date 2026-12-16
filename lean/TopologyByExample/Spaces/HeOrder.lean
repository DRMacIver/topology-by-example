/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import Mathlib.Order.CountableDenseLinearOrder
public import TopologyByExample.Theorems.SparseTwin036

/-!
# `TopologyByExample.Spaces.HeOrder`

Sparse DAG bundle of 4 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.HeIdeal
section _Consolidated_001

/-!
# Slaloms controlling the ranks in a locally compact Scott space

We adapt Lemma 3.1 of Zhengmao He's *A locally compact dcpo is not
Scott sober*. Instead of covers by compact subsets of Cantor space,
we use eventual membership in finite sets of letters.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

namespace TopologyByExample.He

/-- Alphabet at the indicated coordinate. -/
abbrev Letter (k : ℕ) := Fin (2 ^ (k+1))

/-- The product of the alphabets. -/
abbrev Path := ∀ k, Letter k

/-- A sequence of finite coordinate sets. -/
abbrev Mask := ∀ k, Finset (Letter k)

/-- Membership throughout a tail. -/
def Catches (M : Mask) (x : Path) := ∀ᶠ k in atTop, x k ∈ M k

/-- The sets covered at every width by a countable sequence of masks. -/
def Small (A : Set Path) : Prop :=
  ∀ n : ℕ, ∃ M : ℕ → Mask, (∀ j k, (M j k).card ≤ 2 ^ (k / (n+1))) ∧
    ∀ x ∈ A, ∃ j, Catches (M j) x

private theorem small_one (x : Path) : Small {x} := by
  intro n
  refine ⟨fun _ k ↦ {x k}, fun j k ↦ ?_, ?_⟩
  · rw [Finset.card_singleton]
    exact Nat.one_le_two_pow
  · rintro _ rfl
    exact ⟨0, Eventually.of_forall fun _ ↦ Finset.mem_singleton_self _⟩

private theorem small_seq {A : ℕ → Set Path} (ha : ∀ i, Small (A i)) :
    Small (⋃ i, A i) := by
  intro n
  choose M hsize hcat using fun i ↦ ha i n
  let e := Nat.pairEquiv
  refine ⟨fun j ↦ M (e.symm j).1 (e.symm j).2, fun j ↦ hsize _ _, ?_⟩
  intro x hx
  obtain ⟨i, hi⟩ := mem_iUnion.mp hx
  obtain ⟨j, hj⟩ := hcat i x hi
  exact ⟨e (i,j), by simpa using hj⟩

private theorem not_small : ¬Small univ := by
  intro h
  obtain ⟨M, hM, hc⟩ := h 0
  have chooseLetter (k : ℕ) : ∃ l : Letter k, l ∉ M (Nat.unpair k).1 k := by
    have hlt : (M (Nat.unpair k).1 k).card < (Finset.univ : Finset (Letter k)).card := by
      simpa [Letter] using (hM (Nat.unpair k).1 k).trans_lt
        (show 2 ^ (k / 1) < 2 ^ (k+1) by simp [pow_succ])
    obtain ⟨l, _, hl⟩ := Finset.exists_mem_notMem_of_card_lt_card hlt
    exact ⟨l, hl⟩
  choose x hx using chooseLetter
  obtain ⟨j, hj⟩ := hc x trivial
  obtain ⟨k, hk⟩ := eventually_atTop.mp hj
  exact hx (Nat.pair j k) (by simpa using hk _ (Nat.right_le_pair j k))

/-- The additivity of the covering ideal. -/
def κ : Cardinal.{0} :=
  sInf {k | ∃ S : Set (Set Path), (∀ A ∈ S, Small A) ∧ ¬Small (⋃₀ S) ∧ #S = k}

private theorem minimum : ∃ S : Set (Set Path), (∀ A ∈ S, Small A) ∧
    ¬Small (⋃₀ S) ∧ #S = κ := by
  change κ ∈ {k | ∃ S : Set (Set Path), (∀ A ∈ S, Small A) ∧ ¬Small (⋃₀ S) ∧ #S = k}
  refine csInf_mem ⟨_, range (fun x : Path ↦ ({x} : Set Path)), ?_, ?_, rfl⟩
  · rintro _ ⟨x,rfl⟩
    exact small_one x
  · rw [show ⋃₀ range (fun x : Path ↦ ({x} : Set Path)) = univ from
      eq_univ_of_forall fun x ↦ ⟨_, mem_range_self x, rfl⟩]
    exact not_small


private theorem small_empty : Small ∅ :=
  fun _ ↦ ⟨fun _ _ ↦ ∅, fun _ _ ↦ by simp, fun _ hx ↦ hx.elim⟩

/-- Uncountably many stages are required. -/
theorem uncountable_κ : ℵ₀ < κ := by
  obtain ⟨S, hs, hn, he⟩ := minimum
  rw [← he]
  by_contra! hc
  have hne : S.Nonempty := by
    by_contra! h
    exact hn (by rw [h, sUnion_empty]; exact small_empty)
  obtain ⟨A,rfl⟩ := (le_aleph0_iff_set_countable.mp hc).exists_eq_range hne
  rw [sUnion_range] at hn
  exact hn (small_seq fun i ↦ hs _ (mem_range_self i))

/-- An ordinal indexing the stages. -/
abbrev Rank := κ.ord.ToType

/-- There are exactly κ ranks. -/
theorem card_rank : #Rank = κ := mk_ord_toType _

instance : Nonempty Rank := Cardinal.mk_ne_zero_iff.mp
  (card_rank.symm ▸ (aleph0_pos.trans uncountable_κ).ne')

private theorem closed_initial (a : Rank) : #(Iic a) < κ := by
  have hi : #(Iio a) < κ := by
    have he : Cardinal.ord #Rank = typeLT Rank := by
      rw [card_rank, Ordinal.type_toType]
    simpa only [card_rank] using Cardinal.mk_Iio_lt a he
  have he : Iic a = insert a (Iio a) := by
    ext b
    change b ≤ a ↔ b = a ∨ b < a
    exact le_iff_eq_or_lt
  rw [he, mk_insert (by simp : a ∉ Iio a)]
  exact Cardinal.add_lt_of_lt uncountable_κ.le hi (one_lt_aleph0.trans uncountable_κ)

/-- Nested small sets with non-small union. -/
theorem hierarchy : ∃ G : Rank → Set Path,
    Monotone G ∧ (∀ a, Small (G a)) ∧ ¬Small (⋃ a, G a) := by
  obtain ⟨S, hs, hn, he⟩ := minimum
  let e := Classical.choice (Cardinal.eq.mp (card_rank.trans he.symm))
  let H := fun a ↦ (e a).val
  let G := fun a ↦ ⋃₀ (H '' Iic a)
  have hmono : Monotone G := fun _ _ h ↦ sUnion_mono (image_mono (Iic_subset_Iic.mpr h))
  refine ⟨G,hmono,fun a ↦ ?_,fun h ↦ hn ?_⟩
  · by_contra hb
    have hle : κ ≤ #(H '' Iic a) := by
      unfold κ
      refine csInf_le' ⟨H '' Iic a, ?_, hb, rfl⟩
      rintro _ ⟨b,_,rfl⟩
      exact hs _ (e b).property
    exact (closed_initial a).not_ge (hle.trans mk_image_le)
  · have heq : ⋃ a, G a = ⋃₀ S := by
      ext x
      simp only [G, mem_iUnion, mem_sUnion, mem_image, mem_Iic]
      constructor
      · rintro ⟨a,_,⟨b,_,rfl⟩,hx⟩
        exact ⟨_,(e b).property,hx⟩
      · rintro ⟨A,hA,hx⟩
        obtain ⟨a,ha⟩ := e.surjective ⟨A,hA⟩
        exact ⟨a,A,⟨a,le_rfl,by simp [H,ha]⟩,hx⟩
    rwa [heq] at h

/-- The small sets attached to the ranks. -/
def family := hierarchy.choose

/-- Every initial segment is small. -/
theorem small_family (a) : Small (family a) := hierarchy.choose_spec.2.1 a

/-- The sets increase with rank. -/
theorem mono_family : Monotone family := hierarchy.choose_spec.1

/-- Countably many ranks admit a strict common bound. -/
theorem later (s : ℕ → Rank) : ∃ a, ∀ n, s n < a := by
  by_contra! h
  have he : (⋃ n, family (s n)) = ⋃ a, family a := by
    refine le_antisymm (iUnion_mono' fun n ↦ ⟨s n, subset_rfl⟩) ?_
    exact iUnion_mono' fun a ↦ (h a).imp fun _ hn ↦ mono_family hn
  have hu := small_seq fun i ↦ small_family (s i)
  rw [he] at hu
  exact hierarchy.choose_spec.2.2 hu

/-- One positive width exponent rules out capture of the whole hierarchy. -/
theorem obstruction : ∃ d : ℕ, ∀ M : ℕ → Mask,
    (∀ j k, (M j k).card ≤ 2 ^ (k / (d+1))) →
    ∃ a, ∃ x ∈ family a, ∀ j, ¬Catches (M j) x := by
  by_contra! h
  apply hierarchy.choose_spec.2.2
  intro n
  obtain ⟨M, hw, hc⟩ := h n
  refine ⟨M, hw, ?_⟩
  intro x hx
  obtain ⟨a,ha⟩ := mem_iUnion.mp hx
  exact hc a x ha

end TopologyByExample.He

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.HeControl
section _Consolidated_002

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

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.HeRaw
section _Consolidated_003

/-!
# A supply of codes for the stages of He's dcpo

Each ordinal is assigned a type large enough to encode new blocks with
arbitrary prescribed upper sets in earlier stages. This only describes
the codes. The order axioms are imposed separately.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

namespace TopologyByExample.He

private abbrev Tag (X : Type) := Set X × ℕ

private structure Block (X : Type) where
  info : Data
  height : Tag X → ℚ
  rel : Tag X → Tag X → Prop
  outward : Tag X → Set X

private def Stage : Rank → Type :=
  wellFounded_lt.fix fun a old ↦
    let X := Σ b : Iio a, old b b.property
    Block X × Tag X

private abbrev Old (a : Rank) := Σ b : Iio a, Stage b

private def e (a : Rank) : Stage a ≃ Block (Old a) × Tag (Old a) :=
  Equiv.cast (by
    conv_lhs => rw [Stage, WellFounded.fix_eq]
    rfl)

/-- A code can refer to a block and a position within it at an ordinal rank. -/
structure Raw where
  /-- The stage of the code. -/
  rk : Rank
  private code : Stage rk

namespace Raw

private def incl (a : Rank) (b : Old a) : Raw := ⟨b.1,b.2⟩

private theorem earlier {a : Rank} {p : Raw} (hp : p.rk < a) : ∃ i, incl a i = p :=
  ⟨⟨⟨_,hp⟩,p.code⟩,rfl⟩

private def elt {a : Rank} (B : Block (Old a)) (t : Tag (Old a)) : Raw :=
  ⟨a,(e a).symm (B,t)⟩

private theorem elt_inj {a : Rank} (B : Block (Old a)) : Function.Injective (elt B) := by
  intro s t h
  have he : (e a).symm (B,s) = (e a).symm (B,t) := by simpa [elt, Raw.mk.injEq] using h
  exact (Prod.mk.inj ((e a).symm.injective he)).2

/-- An array naming the block. -/
def info (p : Raw) : Data := (e p.rk p.code).1.info

/-- The height written at a code. -/
def ht (p : Raw) : ℚ := (e p.rk p.code).1.height (e p.rk p.code).2

/-- The indicated upper set may contain other entries of the same block and old codes. -/
def up (p : Raw) : Set Raw :=
  let b := (e p.rk p.code).1
  let t := (e p.rk p.code).2
  (elt b '' {s | b.rel t s}) ∪ incl p.rk '' b.outward t

private theorem up_elt {a : Rank} (B : Block (Old a)) (t : Tag (Old a)) :
    up (elt B t) = (elt B '' {s | B.rel t s}) ∪ incl a '' B.outward t := by
  dsimp only [up, elt]
  rw [Equiv.apply_symm_apply]


/-- The position of each prospective point is coded by a set of old points and a number. -/
@[expose] def FitsStage (a : Rank) (J : Type) : Prop :=
  ∃ c : J → Set Raw × ℕ, Function.Injective c ∧ ∀ i, ∀ p ∈ (c i).1, p.rk < a

/-- Every prescribed block has a copy at any stage large enough to encode it. -/
theorem realize {J : Type} (g : Data) (a : Rank) (hj : FitsStage a J) (h : J → ℚ)
    (r : J → J → Prop) (A : J → Set Raw) (ha : ∀ i, ∀ p ∈ A i, p.rk < a) :
    ∃ x : J → Raw, (∀ i, (x i).info = g) ∧ Function.Injective x ∧ (∀ i, (x i).rk = a) ∧
      (∀ i, (x i).ht = h i) ∧
      ∀ i p, p ∈ (x i).up ↔ (∃ j, r i j ∧ x j = p) ∨ p ∈ A i := by
  classical
  obtain ⟨c,hc,hca⟩ := hj
  let t : J → Tag (Old a) := fun i ↦ (incl a ⁻¹' (c i).1, (c i).2)
  have ht : Function.Injective t := by
    have he (i) : incl a '' (t i).1 = (c i).1 :=
      image_preimage_eq_of_subset fun p hp ↦ earlier (hca i p hp)
    intro i j hij
    apply hc
    exact Prod.ext (by rw [← he, ← he, hij]) (show (t i).2 = (t j).2 from congrArg Prod.snd hij)
  let B : Block (Old a) := {
    info := g
    height := Function.extend t h (fun _ ↦ 0)
    rel := Function.extend t (fun i s ↦ ∃ j, r i j ∧ t j = s) (fun _ _ ↦ False)
    outward := Function.extend t (fun i ↦ incl a ⁻¹' A i) (fun _ ↦ ∅) }
  refine ⟨fun i ↦ elt B (t i), ?_, (elt_inj B).comp ht, fun _ ↦ rfl, fun i ↦ ?_, fun i p ↦ ?_⟩
  · intro i
    dsimp only [Raw.info, elt]
    rw [Equiv.apply_symm_apply]
  · dsimp only [Raw.ht, elt]
    rw [Equiv.apply_symm_apply]
    exact ht.extend_apply h (fun _ ↦ 0) i
  · have hr : B.rel (t i) = fun s ↦ ∃ j, r i j ∧ t j = s := by
      dsimp only [B]
      rw [ht.extend_apply]
    have he : B.outward (t i) = incl a ⁻¹' A i := by
      dsimp only [B]
      rw [ht.extend_apply]
    have hs : A i ⊆ range (incl a) := fun q hq ↦ earlier (ha i q hq)
    rw [up_elt, hr, he, image_preimage_eq_of_subset hs, mem_union]
    refine or_congr ?_ Iff.rfl
    constructor
    · rintro ⟨s, ⟨j,hj,rfl⟩, rfl⟩
      exact ⟨j,hj,rfl⟩
    · rintro ⟨j,hj,rfl⟩
      exact ⟨t j, ⟨j,hj,rfl⟩, rfl⟩

end Raw

end TopologyByExample.He

end
end _Consolidated_003

-- Source: TopologyByExample.Spaces.HeOrder
section _Consolidated_004

/-!
# The ordered space of valid codes

We retain the blocks satisfying the order and trace conditions of
Zhengmao He's *A locally compact dcpo is not Scott sober*. To prove directed
completeness we need only check the directed subsets within each block.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

namespace TopologyByExample.He

/-- A set of letters bounds the marker of the given point at the indicated coordinate. -/
def Bounds (i : Coord) (S : Finset (Letter i.2.2)) (x : Raw) : Prop :=
  x.ht = i.1 → Γ x.rk i.2.1 i.2.2 ⊆ S

/-- The axioms imposed at a code. The last one suffices for directed
completeness by restricting to the part above an element of minimal rank. -/
structure Good (x : Raw) : Prop where
  refl : x ∈ x.up
  anti : ∀ y ∈ x.up, x ∈ y.up → x = y
  trans : ∀ y ∈ x.up, y.up ⊆ x.up
  rank : ∀ y ∈ x.up, y.rk ≤ x.rk
  height : ∀ y ∈ x.up, x.ht ≤ y.ht
  trace : ∀ i : Coord, ∃ S : Finset (Letter i.2.2),
    S.card ≤ width (u x.ht) (weight i) ∧ ∀ y ∈ x.up, Bounds i S y
  sup : ∀ D : Set Raw, D.Nonempty → (∀ y ∈ D, y ∈ x.up ∧ y.rk = x.rk) →
    DirectedOn (fun y z ↦ z ∈ y.up) D →
    ∃ z, (∀ y ∈ D, z ∈ y.up) ∧ (∀ w, (∀ y ∈ D, w ∈ y.up) → w ∈ z.up) ∧
      ∀ t < z.ht, ∃ y ∈ D, t < y.ht

/-- An admissible code and its upper bounds obey all the axioms. -/
def Safe (x : Raw) : Prop := Good x ∧ ∀ y ∈ x.up, Good y

theorem Safe.above {x y : Raw} (h : Safe x) (hy : y ∈ x.up) : Safe y :=
  ⟨h.2 y hy, fun _ hz ↦ h.2 _ (h.1.trans y hy hz)⟩

end TopologyByExample.He

namespace TopologyByExample

open He

/-- A point of the locally compact non-sober dcpo. -/
@[ext] structure HeDcpo where
  /-- Code in the hierarchy. -/
  raw : Raw
  /-- Validity is required throughout its upper cone. -/
  safe : Safe raw

namespace HeDcpo

/-- The rational height. -/
def ht (x : HeDcpo) := x.raw.ht

/-- The ordinal rank. -/
def rk (x : HeDcpo) := x.raw.rk

instance : PartialOrder HeDcpo where
  le x y := y.raw ∈ x.raw.up
  le_refl x := x.safe.1.refl
  le_antisymm x y h g := HeDcpo.ext (x.safe.1.anti y.raw h g)
  le_trans x y z h g := x.safe.1.trans y.raw h g

theorem rk_anti {x y : HeDcpo} (h : x ≤ y) : y.rk ≤ x.rk := x.safe.1.rank _ h

theorem ht_mono {x y : HeDcpo} (h : x ≤ y) : x.ht ≤ y.ht := x.safe.1.height _ h

/-- The trace bound on the whole upper cone. -/
theorem cone (x : HeDcpo) (i : Coord) : ∃ S : Finset (Letter i.2.2),
    S.card ≤ width (u x.ht) (weight i) ∧
    ∀ y ≥ x, y.ht = i.1 → Γ y.rk i.2.1 i.2.2 ⊆ S := by
  obtain ⟨S,hs,hb⟩ := x.safe.1.trace i
  exact ⟨S,hs,fun _ hy ↦ hb _ hy⟩

/-- Every directed subset has a supremum with height the supremum of the heights. -/
theorem complete (D : Set HeDcpo) (hne : D.Nonempty) (hd : DirectedOn (· ≤ ·) D) :
    ∃ z, IsLUB D z ∧ ∀ t < z.ht, ∃ y ∈ D, t < y.ht := by
  obtain ⟨_,⟨x,hx,rfl⟩,hm⟩ := wellFounded_lt.has_min (rk '' D) (hne.image rk)
  let E := D ∩ Ici x
  have cofinal (y) (hy : y ∈ D) : ∃ z ∈ E, y ≤ z := by
    obtain ⟨z,hz,hyz,hxz⟩ := hd y hy x hx
    exact ⟨z,⟨hz,hxz⟩,hyz⟩
  have hxe : x ∈ E := ⟨hx,le_refl x⟩
  have he : ∀ y ∈ raw '' E, y ∈ x.raw.up ∧ y.rk = x.raw.rk := by
    rintro _ ⟨y,hy,rfl⟩
    exact ⟨hy.2, (rk_anti hy.2).antisymm (le_of_not_gt (hm _ (mem_image_of_mem _ hy.1)))⟩
  have hh : DirectedOn (fun y z : Raw ↦ z ∈ y.up) (raw '' E) := by
    rintro _ ⟨y,hy,rfl⟩ _ ⟨z,hz,rfl⟩
    obtain ⟨w,hw,hyw,hzw⟩ := hd y hy.1 z hz.1
    exact ⟨_, mem_image_of_mem raw (show w ∈ E from ⟨hw,le_trans hy.2 hyw⟩), hyw, hzw⟩
  obtain ⟨z,hz,hu,ht⟩ := x.safe.1.sup _ ((show E.Nonempty from ⟨x,hxe⟩).image raw) he hh
  let p : HeDcpo := ⟨z, x.safe.above (hz _ (mem_image_of_mem _ hxe))⟩
  refine ⟨p,⟨?_,?_⟩,fun t h ↦ ?_⟩
  · intro y hy
    obtain ⟨w,hw,hyw⟩ := cofinal y hy
    exact hyw.trans (hz _ (mem_image_of_mem _ hw))
  · intro w hw
    exact hu w.raw (by rintro _ ⟨y,hy,rfl⟩; exact hw hy.1)
  · obtain ⟨_,⟨y,hy,rfl⟩,hh⟩ := ht t h
    exact ⟨y,hy.1,hh⟩

end HeDcpo

end TopologyByExample

end
end _Consolidated_004
