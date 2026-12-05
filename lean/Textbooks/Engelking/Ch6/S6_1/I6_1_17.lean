import Engelking.Glossary.Ch6
import Engelking.Ch2.S2_5.I2_5_4
open Set Topology
namespace Engelking

-- LOCAL DEF (helper for the bonding maps): for `j ≤ i`, the piece `X_i` lies in `X_j`. The statement
-- is the claim `example617Piece_subset` below; it is proved here because the bonding maps need it as data.
/-- Engelking 6.1.17. Auxiliary: for `j ≤ i`, the piece `X_i` is contained in `X_j`. -/
theorem example617Piece_anti_aux {i j : ℕ+} (h : j ≤ i) :
    example617Piece i ⊆ example617Piece j := by
  rintro p ⟨hX, h1, h2⟩
  have hji : (j : ℝ) ≤ (i : ℝ) := by exact_mod_cast h
  have hjpos : (0 : ℝ) < (j : ℝ) := by exact_mod_cast j.pos
  have hle : 1 / (i : ℝ) ≤ 1 / (j : ℝ) := one_div_le_one_div_of_le hjpos hji
  refine ⟨hX, ?_, ?_⟩
  · linarith
  · linarith

-- LOCAL DEF (helper): the point `(0, 1/i)` lies in `X_i`; used as the value of the bonding maps when `ρ ≰ σ`.
/-- Engelking 6.1.17. Auxiliary: the point `(0, 1/i)` belongs to `X_i`. -/
theorem example617_pt_mem (i : ℕ+) : ((0 : ℝ), 1 / (i : ℝ)) ∈ example617Piece i := by
  have hpos : (0 : ℝ) < 1 / (i : ℝ) := by positivity
  refine ⟨fun h => hpos.ne' h.1, ?_, ?_⟩
  · show |(0 : ℝ)| ≤ 1 + 1 / (i : ℝ)
    rw [abs_zero]
    linarith
  · show |1 / (i : ℝ)| ≤ 1 / (i : ℝ)
    rw [abs_of_pos hpos]

-- LOCAL DEF: the bonding maps `π^σ_ρ` of the inverse sequence of 6.1.17. For `ρ ≤ σ` this is the inclusion
-- `X_σ ⊆ X_ρ`. For `ρ ≰ σ` the book puts no condition on the value, so a fixed point of `X_ρ` is used.
noncomputable def example617Bond (σ ρ : ℕ+) :
    ↥(example617Piece σ) → ↥(example617Piece ρ) :=
  if h : ρ ≤ σ then fun x => ⟨x.1, example617Piece_anti_aux h x.2⟩
  else fun _ => ⟨((0 : ℝ), 1 / (ρ : ℝ)), example617_pt_mem ρ⟩

theorem example617Bond_val {σ ρ : ℕ+} (h : ρ ≤ σ) (x : ↥(example617Piece σ)) :
    (example617Bond σ ρ x).1 = x.1 := by
  simp [example617Bond, h]

-- LOCAL DEF: the inverse sequence `{X_i, π^i_j}` of 6.1.17, with `X_i` the subspace `example617Piece i` of ℝ².
noncomputable def example617Sequence :
    InverseSequence (fun i : ℕ+ => ↥(example617Piece i)) where
  bond := example617Bond
  continuous_bond := fun σ ρ h => by
    have hfun : example617Bond σ ρ = fun x => ⟨x.1, example617Piece_anti_aux h x.2⟩ := by
      funext x
      simp [example617Bond, h]
    rw [hfun]
    exact continuous_subtype_val.subtype_mk _
  bond_comp := fun σ ρ τ hτρ hρσ => by
    funext x
    apply Subtype.ext
    rw [Function.comp_apply, example617Bond_val hτρ, example617Bond_val hρσ,
      example617Bond_val (hτρ.trans hρσ)]
  bond_self := fun σ => by
    funext x
    apply Subtype.ext
    exact example617Bond_val le_rfl x
  directed := pnat_directed

-- Helper: a real number bounded above by every `1/i` (`i ∈ ℕ+`) is at most `0`.
private lemma pnat_inv_le_zero {c : ℝ} (h : ∀ i : ℕ+, c ≤ 1 / (i : ℝ)) : c ≤ 0 := by
  by_contra hneg
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (not_le.1 hneg)
  have h2 := h ⟨n + 1, Nat.succ_pos n⟩
  simp only [PNat.mk_coe, Nat.cast_add, Nat.cast_one] at h2
  linarith

-- Helper: a point `(a, 0)` with `|a| ≤ 1` outside the open interval `(-1, 1)` lies in every `X_i`.
private lemma pt_mem_piece_of_abs {a : ℝ} (ha : |a| ≤ 1) (hnot : ¬ (-1 < a ∧ a < 1)) (i : ℕ+) :
    ((a : ℝ), (0 : ℝ)) ∈ example617Piece i := by
  refine ⟨fun h => hnot ⟨h.2.1, h.2.2⟩, ?_, ?_⟩
  · show |a| ≤ 1 + 1 / (i : ℝ)
    have : (0 : ℝ) ≤ 1 / (i : ℝ) := by positivity
    linarith
  · show |(0 : ℝ)| ≤ 1 / (i : ℝ)
    rw [abs_zero]
    positivity

-- Helper: a point lying in every `X_i` is one of `x₁ = (-1,0)` and `x₂ = (1,0)`.
private lemma eq_of_forall_piece (v : ℝ × ℝ) (h : ∀ i : ℕ+, v ∈ example617Piece i) :
    v = ((-1 : ℝ), (0 : ℝ)) ∨ v = ((1 : ℝ), (0 : ℝ)) := by
  have hv2 : v.2 = 0 := by
    have : |v.2| ≤ 0 := pnat_inv_le_zero (fun i => (h i).2.2)
    exact abs_nonpos_iff.1 this
  have hv1 : |v.1| ≤ 1 := by
    have : |v.1| - 1 ≤ 0 := pnat_inv_le_zero (fun i => by linarith [(h i).2.1])
    linarith
  have hnot : ¬ (-1 < v.1 ∧ v.1 < 1) := fun hh => (h 1).1 ⟨hv2, hh.1, hh.2⟩
  obtain ⟨hl, hr⟩ := abs_le.1 hv1
  by_cases hm : v.1 = -1
  · exact Or.inl (Prod.ext hm hv2)
  · by_cases hp : v.1 = 1
    · exact Or.inr (Prod.ext hp hv2)
    · exact absurd ⟨lt_of_le_of_ne hl (Ne.symm hm), lt_of_le_of_ne hr hp⟩ hnot

-- Helper: the constant thread with value `v`, for a point `v` lying in every `X_i`.
private def constThread (v : ℝ × ℝ) (hv : ∀ i : ℕ+, v ∈ example617Piece i) :
    InverseSystem.Limit example617Sequence :=
  ⟨fun i => ⟨v, hv i⟩, fun _ _ h => Subtype.ext (example617Bond_val h _)⟩

-- Helper: the sets used to decompose `X_a = example617Piece` (with `a = 1/i`) into four convex rectangles.
private def pU (a : ℝ) : Set (ℝ × ℝ) := Icc (-(1 + a)) (1 + a) ×ˢ Ioc 0 a
private def pD (a : ℝ) : Set (ℝ × ℝ) := Icc (-(1 + a)) (1 + a) ×ˢ Ico (-a) 0
private def pR (a : ℝ) : Set (ℝ × ℝ) := Icc 1 (1 + a) ×ˢ Icc (-a) a
private def pL (a : ℝ) : Set (ℝ × ℝ) := Icc (-(1 + a)) (-1) ×ˢ Icc (-a) a

private lemma mem_pU {a x y : ℝ} (hx1 : -(1 + a) ≤ x) (hx2 : x ≤ 1 + a) (hy1 : 0 < y) (hy2 : y ≤ a) :
    (x, y) ∈ pU a :=
  Set.mk_mem_prod (Set.mem_Icc.2 ⟨hx1, hx2⟩) (Set.mem_Ioc.2 ⟨hy1, hy2⟩)

private lemma mem_pD {a x y : ℝ} (hx1 : -(1 + a) ≤ x) (hx2 : x ≤ 1 + a) (hy1 : -a ≤ y) (hy2 : y < 0) :
    (x, y) ∈ pD a :=
  Set.mk_mem_prod (Set.mem_Icc.2 ⟨hx1, hx2⟩) (Set.mem_Ico.2 ⟨hy1, hy2⟩)

private lemma mem_pR {a x y : ℝ} (hx1 : 1 ≤ x) (hx2 : x ≤ 1 + a) (hy1 : -a ≤ y) (hy2 : y ≤ a) :
    (x, y) ∈ pR a :=
  Set.mk_mem_prod (Set.mem_Icc.2 ⟨hx1, hx2⟩) (Set.mem_Icc.2 ⟨hy1, hy2⟩)

private lemma mem_pL {a x y : ℝ} (hx1 : -(1 + a) ≤ x) (hx2 : x ≤ -1) (hy1 : -a ≤ y) (hy2 : y ≤ a) :
    (x, y) ∈ pL a :=
  Set.mk_mem_prod (Set.mem_Icc.2 ⟨hx1, hx2⟩) (Set.mem_Icc.2 ⟨hy1, hy2⟩)

private lemma pU_convex (a : ℝ) : Convex ℝ (pU a) := (convex_Icc _ _).prod (convex_Ioc _ _)
private lemma pD_convex (a : ℝ) : Convex ℝ (pD a) := (convex_Icc _ _).prod (convex_Ico _ _)
private lemma pR_convex (a : ℝ) : Convex ℝ (pR a) := (convex_Icc _ _).prod (convex_Icc _ _)
private lemma pL_convex (a : ℝ) : Convex ℝ (pL a) := (convex_Icc _ _).prod (convex_Icc _ _)

-- Helper: the piece `X_i` (for `a = 1/i > 0`) is the union of the four rectangles.
private lemma piece_eq (a : ℝ) (ha : 0 < a) :
    example617Set ∩ {p : ℝ × ℝ | |p.1| ≤ 1 + a ∧ |p.2| ≤ a} = ((pU a ∪ pR a) ∪ pL a) ∪ pD a := by
  ext ⟨x, y⟩
  constructor
  · rintro ⟨hne, hx, hy⟩
    rw [abs_le] at hx hy
    obtain ⟨hx1, hx2⟩ := hx
    obtain ⟨hy1, hy2⟩ := hy
    rcases lt_trichotomy y 0 with hy0 | hy0 | hy0
    · exact Or.inr (mem_pD hx1 hx2 hy1 hy0)
    · subst hy0
      by_cases hx' : 1 ≤ x
      · exact Or.inl (Or.inl (Or.inr (mem_pR hx' hx2 hy1 hy2)))
      · have hxl : x ≤ -1 := by
          by_contra hc
          exact hne ⟨rfl, not_le.1 hc, not_le.1 hx'⟩
        exact Or.inl (Or.inr (mem_pL hx1 hxl hy1 hy2))
    · exact Or.inl (Or.inl (Or.inl (mem_pU hx1 hx2 hy0 hy2)))
  · rintro (((h | h) | h) | h)
    · obtain ⟨⟨h1, h2⟩, h3, h4⟩ := h
      exact ⟨fun hh => h3.ne' hh.1, abs_le.2 ⟨by linarith, by linarith⟩, abs_le.2 ⟨by linarith, by linarith⟩⟩
    · obtain ⟨⟨h1, h2⟩, h3, h4⟩ := h
      exact ⟨fun hh => by have := hh.2.2; linarith, abs_le.2 ⟨by linarith, by linarith⟩, abs_le.2 ⟨by linarith, by linarith⟩⟩
    · obtain ⟨⟨h1, h2⟩, h3, h4⟩ := h
      exact ⟨fun hh => by have := hh.2.1; linarith, abs_le.2 ⟨by linarith, by linarith⟩, abs_le.2 ⟨by linarith, by linarith⟩⟩
    · obtain ⟨⟨h1, h2⟩, h3, h4⟩ := h
      exact ⟨fun hh => h4.ne hh.1, abs_le.2 ⟨by linarith, by linarith⟩, abs_le.2 ⟨by linarith, by linarith⟩⟩

-- Helper: the union of the four rectangles is connected.
private lemma pieces_preconnected (a : ℝ) (ha : 0 < a) :
    IsPreconnected ((pU a ∪ pR a) ∪ pL a ∪ pD a) := by
  have hUR : IsPreconnected (pU a ∪ pR a) :=
    IsPreconnected.union' ⟨(1, a / 2), mem_pU (by linarith) (by linarith) (by linarith) (by linarith),
      mem_pR (by linarith) (by linarith) (by linarith) (by linarith)⟩
      (pU_convex a).isPreconnected (pR_convex a).isPreconnected
  have hURL : IsPreconnected ((pU a ∪ pR a) ∪ pL a) :=
    IsPreconnected.union' ⟨(-1, a / 2), Or.inl (mem_pU (by linarith) (by linarith) (by linarith) (by linarith)),
      mem_pL (by linarith) (by linarith) (by linarith) (by linarith)⟩
      hUR (pL_convex a).isPreconnected
  exact IsPreconnected.union' ⟨(1, -a / 2), Or.inl (Or.inr
      (mem_pR (by linarith) (by linarith) (by linarith) (by linarith))),
    mem_pD (by linarith) (by linarith) (by linarith) (by linarith)⟩
    hURL (pD_convex a).isPreconnected

/-- Engelking 6.1.17. Each space `X_i` is connected. -/
theorem example617Piece_preconnectedSpace (i : ℕ+) :
    PreconnectedSpace ↥(example617Piece i) := by
  rw [← isPreconnected_iff_preconnectedSpace]
  have ha : (0 : ℝ) < 1 / (i : ℝ) := by positivity
  unfold example617Piece
  rw [piece_eq (1 / (i : ℝ)) ha]
  exact pieces_preconnected _ ha

/-- Engelking 6.1.17. For `j ≤ i`, `X_i` is contained in `X_j`. -/
theorem example617Piece_subset {i j : ℕ+} (h : j ≤ i) :
    example617Piece i ⊆ example617Piece j :=
  example617Piece_anti_aux h

/-- Engelking 6.1.17. For `j ≤ i`, the bonding map `π^i_j` of the inverse sequence is a topological
embedding of `X_i` in `X_j`. -/
theorem example617Sequence_bond_isEmbedding {i j : ℕ+} (h : j ≤ i) :
    IsEmbedding (example617Sequence.bond i j) := by
  have hfun : example617Sequence.bond i j = Set.inclusion (example617Piece_anti_aux h) := by
    funext x
    exact Subtype.ext (example617Bond_val h x)
  rw [hfun]
  exact subspaceInclusion_isEmbedding _

/-- Engelking 6.1.17. For `j ≤ i`, the bonding map `π^i_j` is the inclusion of `X_i` in `X_j`. -/
theorem example617Sequence_bond_apply {i j : ℕ+} (h : j ≤ i) (x : ↥(example617Piece i)) :
    (example617Sequence.bond i j x).1 = x.1 :=
  example617Bond_val h x

/-- Engelking 6.1.17. Every thread of the inverse sequence is constant, with value `(-1, 0)` (the point `x₁`)
or with value `(1, 0)` (the point `x₂`). -/
theorem example617Limit_thread_const (x : InverseSystem.Limit example617Sequence) :
    (∀ i : ℕ+, (x.1 i).1 = ((-1 : ℝ), (0 : ℝ))) ∨ (∀ i : ℕ+, (x.1 i).1 = ((1 : ℝ), (0 : ℝ))) := by
  have hval : ∀ σ ρ : ℕ+, ρ ≤ σ → (x.1 σ).1 = (x.1 ρ).1 := by
    intro σ ρ h
    have hx := congrArg Subtype.val (x.2 σ ρ h)
    exact (example617Bond_val h (x.1 σ)).symm.trans hx
  have hconst : ∀ i : ℕ+, (x.1 i).1 = (x.1 1).1 := fun i => by
    have h1 := hval (max i 1) i (le_max_left i 1)
    have h2 := hval (max i 1) 1 (le_max_right i 1)
    exact h1.symm.trans h2
  have hmem : ∀ i : ℕ+, (x.1 1).1 ∈ example617Piece i := fun i => by
    have h := (x.1 i).2
    rw [hconst i] at h
    exact h
  rcases eq_of_forall_piece (x.1 1).1 hmem with h | h
  · exact Or.inl fun i => (hconst i).trans h
  · exact Or.inr fun i => (hconst i).trans h

/-- Engelking 6.1.17. The point `x₁ = (-1, 0)` belongs to the limit of the inverse sequence. -/
theorem example617Limit_exists_x1 :
    ∃ x : InverseSystem.Limit example617Sequence, ∀ i : ℕ+, (x.1 i).1 = ((-1 : ℝ), (0 : ℝ)) :=
  ⟨constThread ((-1 : ℝ), (0 : ℝ))
    (fun i => pt_mem_piece_of_abs (a := -1) (by norm_num) (fun h => lt_irrefl _ h.1) i),
    fun _ => rfl⟩

/-- Engelking 6.1.17. The point `x₂ = (1, 0)` belongs to the limit of the inverse sequence. -/
theorem example617Limit_exists_x2 :
    ∃ x : InverseSystem.Limit example617Sequence, ∀ i : ℕ+, (x.1 i).1 = ((1 : ℝ), (0 : ℝ)) :=
  ⟨constThread ((1 : ℝ), (0 : ℝ))
    (fun i => pt_mem_piece_of_abs (a := 1) (by norm_num) (fun h => lt_irrefl _ h.2) i),
    fun _ => rfl⟩

/-- Engelking 6.1.17. The limit of the inverse sequence `{X_i, π^i_j}` is not connected. -/
theorem example617Limit_not_preconnectedSpace :
    ¬ PreconnectedSpace (InverseSystem.Limit example617Sequence) := by
  intro hpc
  have h1 : Continuous (fun x : InverseSystem.Limit example617Sequence => (x.1 1).1) :=
    continuous_subtype_val.comp ((continuous_apply 1).comp continuous_subtype_val)
  have hf : Continuous (fun x : InverseSystem.Limit example617Sequence => (x.1 1).1.1) :=
    continuous_fst.comp h1
  let x1 := constThread ((-1 : ℝ), (0 : ℝ))
    (fun i => pt_mem_piece_of_abs (a := -1) (by norm_num) (fun h => lt_irrefl _ h.1) i)
  let x2 := constThread ((1 : ℝ), (0 : ℝ))
    (fun i => pt_mem_piece_of_abs (a := 1) (by norm_num) (fun h => lt_irrefl _ h.2) i)
  have hsub := intermediate_value_univ x1 x2 hf
  have h0 : (0 : ℝ) ∈ Icc ((x1.1 1).1.1) ((x2.1 1).1.1) :=
    ⟨show (-1 : ℝ) ≤ 0 by norm_num, show (0 : ℝ) ≤ 1 by norm_num⟩
  obtain ⟨y, hy⟩ := hsub h0
  have hy' : (y.1 1).1.1 = 0 := hy
  rcases example617Limit_thread_const y with h | h
  · rw [h 1] at hy'
    norm_num at hy'
  · rw [h 1] at hy'
    norm_num at hy'

end Engelking
