/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionPromise.Fusion
import TopologyByExample.Forcing.PartitionPromise.Doubling
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Definability.Choice
import all TopologyByExample.Forcing.PartitionPromise.Fusion
import all TopologyByExample.Forcing.PartitionForcing.Fusion

/-!
# Fusion for perfect trees with promises along definable steps

A state consists of a condition `(T, F)`, a branch `y` through `T`, and further data. Suppose that a
definable relation admits steps from each state to states with conditions in parts of `T` which
branch off `y` arbitrarily late, and with points which lie in no member of `F` containing `y`. Then
there is a condition whose tree and family have the following property: each perfect tree inside
the tree of a state that has been reached has a cone inside the tree of a next state. So a generic
filter which contains the condition follows a run of steps.

The proof uses the binary fusion of `PartitionPromise.Fusion`. There the state `false :: σ` has the
same point as `σ`, and the state `true :: σ` has a new point, so that the infinitely many successors
of a state are the states `true :: false :: … :: false :: σ`. In contrast to that fusion the
requirements need not be dense: they may depend on the state.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionPromise

open TransitiveModel PartitionForcing PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {E D L S T₀ F₀ W X : ZFSet.{u}}
  {T F y a : List Bool → ZFSet.{u}}

/-- A list with a member `true` ends in `true` followed by members `false`. -/
private theorem exists_last_true (ρ : List Bool) :
    (∃ j, ρ = List.replicate j false) ∨
      ∃ ρ' j, ρ = ρ' ++ true :: List.replicate j false := by
  induction ρ with
  | nil => exact .inl ⟨0, rfl⟩
  | cons b ρ ih =>
    rcases ih with ⟨j, rfl⟩ | ⟨ρ', j, rfl⟩
    · cases b
      · exact .inl ⟨j + 1, rfl⟩
      · exact .inr ⟨[], j, rfl⟩
    · exact .inr ⟨b :: ρ', j, rfl⟩

namespace StateTree

private theorem point_replicate (H : StateTree V E D T₀ F₀ L T F y a) (σ : List Bool) (j : ℕ) :
    y (List.replicate j false ++ σ) = y σ := by
  induction j with
  | zero => rfl
  | succ j ih => exact (H.point _).trans ih

/-- Each perfect tree inside the tree of the fusion and the tree of a state has a cone inside the
tree of a successor with a new point. -/
private theorem exists_successor (H : StateTree V E D T₀ F₀ L T F y a) (hS : Fused V T F S X)
    (hW : IsSacksTree V W) (hWS : W ⊆ S) {σ : List Bool} (hσ : W ⊆ T σ) :
    ∃ j, ∃ u ∈ W, subtreeAt W u ⊆ T (true :: (List.replicate j false ++ σ)) := by
  have hp := (H.level σ).ray.point
  -- a node off the point of the state
  obtain ⟨v, hv, hvy⟩ : ∃ v ∈ W, ¬v ⊆ y σ := by
    obtain ⟨s, -, -, h0, h1⟩ := hW.exists_split hW.2.2.1
    by_contra hno
    push Not at hno
    have hf := isFunction_of_isFunc hp
    exact empty_ne_zfNat_one (hf.2 _ _ _ (hno _ h0 (mem_snoc.mpr (.inl rfl)))
      (hno _ h1 (mem_snoc.mpr (.inl rfl))))
  have hvB := hW.2.1 hv
  obtain ⟨m, hm, -⟩ := exists_isFunc_of_mem_rndBinSeqs hvB
  have hC := hW.subtree hv
  have hCW : subtreeAt W v ⊆ W := ZFSet.sep_subset
  obtain ⟨-, ⟨ρ, hl, rfl⟩, u, hu, hsub⟩ := exists_cone hC
    ((_root_.List.finite_length_eq Bool (m + σ.length)).image T) (by
      rintro _ ⟨σ, -, rfl⟩ v hv w hw h
      exact (H.thin σ).2.1.prefix_mem hv (node_fin hw) h) fun u hu ↦ by
      obtain ⟨σ, hl, h⟩ := ((hS.mem_tree u).mp (hWS (hCW hu))).2 (m + σ.length)
      exact ⟨_, ⟨σ, hl, rfl⟩, h⟩
  have hC' := hC.subtree hu
  have hvC := (node_mem_of_subtree hC' hvB
    fun w hw ↦ (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hw).1).2).1
  have hvρ := (H.near ρ (hsub hvC) (hm ▸ zfNat_subset_iff.mpr (by
    have : ρ.length = m + σ.length := hl
    omega))).1
  have hl' : ρ.length = m + σ.length := hl
  obtain ⟨ρ', τ, rfl, hτ⟩ : ∃ ρ' τ : List Bool, ρ' ++ τ = ρ ∧ τ.length = σ.length :=
    ⟨_, _, List.take_append_drop m ρ, by simp; omega⟩
  -- the state lies above the given one
  obtain rfl : τ = σ := by
    by_contra hne
    obtain ⟨n, hn, h⟩ := H.apart τ σ hτ hne
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨w, hw, -, hd⟩ := exists_long hC' hC'.2.2.1 (n + 1)
    have := h w ((H.anti ρ' τ).1 (hsub hw)) (hσ (hCW (ZFSet.mem_sep.mp hw).1))
    exact absurd (zfNat_subset_iff.mp fun _ h ↦ this (hd h)) (by omega)
  rcases exists_last_true ρ' with ⟨j, rfl⟩ | ⟨ρ₁, j, rfl⟩
  · exact (hvy (H.point_replicate τ j ▸ hvρ)).elim
  · obtain ⟨u', hu', huu', hvu'⟩ := (node_mem_of_subtree hC' hvB
      fun w hw ↦ (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hw).1).2).2 u
        (ZFSet.mem_sep.mpr ⟨hu, .inl fun _ h ↦ h⟩)
    refine ⟨j, u', hCW (ZFSet.mem_sep.mp hu').1, fun w hw ↦ ?_⟩
    refine (H.anti ρ₁ (true :: (List.replicate j false ++ τ))).1 ?_
    rw [← List.cons_append, ← List.append_assoc]
    obtain ⟨hwW, h | h⟩ := ZFSet.mem_sep.mp hw
    · exact (H.thin _).2.1.prefix_mem (hsub hu') (node_fin (hW.2.1 hwW)) h
    · exact hsub (ZFSet.mem_sep.mpr ⟨ZFSet.mem_sep.mpr ⟨hwW, .inr fun _ h' ↦ h (hvu' h')⟩,
        .inr fun _ h' ↦ h (huu' h')⟩)

end StateTree

/-! ### States and steps -/

variable {A C C' F' T' Z d d' k n p s t w x x' y₀ y' z₀ z₁ d₀ : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- The members of `L` are states: conditions with a branch and with data in `Z`. -/
structure States (V : Set ZFSet.{u}) [TransitiveModel V] (L Z : ZFSet.{u}) : Prop where
  mem : L ∈ V
  data : Z ∈ V
  sub : ∀ x ∈ L, ∃ T F y, ∃ d ∈ Z, x = code T F y d
  cond : ∀ {T F y d}, code T F y d ∈ L → ZFSet.pair T F ∈ (promisePoset V).P
  curve : ∀ {T F y d}, code T F y d ∈ L → y ∈ V
  point : ∀ {T F y d}, code T F y d ∈ L → IsPoint y
  branch : ∀ {T F y d}, code T F y d ∈ L → Branch T y

/-- The tree `T'` lies in a part of `T` which branches off `y` after `t`, the family `F'` contains
`F`, and the point `y'` lies in no member of `F` which contains `y`. -/
structure Enters (T F y t T' F' y' : ZFSet.{u}) : Prop where
  tree : T' ⊆ T
  family : F ⊆ F'
  off : ∃ u ∈ T, t ⊆ u ∧ ¬u ⊆ y ∧ ∀ v ∈ T', v ⊆ u ∨ u ⊆ v
  avoid : ∀ b ∈ F, Branch b y → ¬Branch b y'

/-- From each state there are steps to states in late parts of its tree. -/
def Steps (L : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ k ∈ ZFSet.omega.{u}, ∀ T F y d, code T F y d ∈ L → ∀ t ∈ rndBinSeqs.{u}, t ⊆ y →
    ∃ T' F' y' d', code T' F' y' d' ∈ L ∧ R k (code T F y d) (code T' F' y' d') ∧
      Enters T F y t T' F' y'

/-- The condition `(S, F)` follows runs of steps from the state `x₀`. The set `A` consists of the
states which are reached, with their times and with cones of their trees. -/
structure Follows (V : Set ZFSet.{u}) [TransitiveModel V] (L : ZFSet.{u})
    (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (x₀ S F A : ZFSet.{u}) : Prop where
  mem : A ∈ V
  start : ∃ C, ZFSet.pair (zfNat 0) (ZFSet.pair C x₀) ∈ A ∧ S ⊆ C
  state : ∀ {k C x}, ZFSet.pair k (ZFSet.pair C x) ∈ A → x ∈ L
  tree : ∀ {k C T F' y d}, ZFSet.pair k (ZFSet.pair C (code T F' y d)) ∈ A → C ⊆ T
  thin : ∀ {k C T F' y d}, ZFSet.pair k (ZFSet.pair C (code T F' y d)) ∈ A → ∀ W, W ⊆ C →
    Thin V F W → Thin V F' W
  next : ∀ {k : ℕ} {C x}, ZFSet.pair (zfNat k) (ZFSet.pair C x) ∈ A → ∀ W, IsSacksTree V W →
    W ⊆ S → W ⊆ C → ∃ u ∈ W, ∃ C' x', ZFSet.pair (zfNat (k + 1)) (ZFSet.pair C' x') ∈ A ∧
      R (zfNat k) x x' ∧ subtreeAt W u ⊆ C'

/-- A position in the binary tree: a time, a cone of the tree of a state, and the state. -/
private noncomputable abbrev pos (k S T F y d : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair k (ZFSet.pair S (code T F y d))

private theorem pos_inj {k' S' T' F' y' d' S k T F y d : ZFSet.{u}}
    (h : pos k S T F y d = pos k' S' T' F' y' d') :
    k = k' ∧ S = S' ∧ T = T' ∧ F = F' ∧ y = y' ∧ d = d' := by
  obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp h
  obtain ⟨h₃, h₄⟩ := ZFSet.pair_inj.mp h₂
  obtain ⟨h₅, h₆, h₇, h₈⟩ := code_inj h₄
  exact ⟨h₁, h₃, h₅, h₆, h₇, h₈⟩

/-- The tree `S` is the cone of `T` at an initial segment of `y` of length at least `n`. -/
private def IsConeAt (n S T y : ZFSet.{u}) : Prop :=
  ∃ s ∈ rndBinSeqs.{u}, s ⊆ y ∧ n ⊆ dom s ∧ S = subtreeAt T s

/-- The positions at level `n`. -/
private def AtLevel (V : Set ZFSet.{u}) [TransitiveModel V] (L Z n w : ZFSet.{u}) : Prop :=
  ∃ k ∈ ZFSet.omega.{u}, ∃ S ∈ nodeSets V, ∃ T ∈ nodeSets V, ∃ F ∈ families V, ∃ y ∈ curves V,
    ∃ d ∈ Z, w = pos k S T F y d ∧ code T F y d ∈ L ∧ IsConeAt n S T y

/-- The two successors of a position. -/
private def Move (V : Set ZFSet.{u}) [TransitiveModel V] (L Z : ZFSet.{u})
    (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (n w z₀ z₁ : ZFSet.{u}) : Prop :=
  ∃ k ∈ ZFSet.omega.{u}, ∃ S ∈ nodeSets V, ∃ T ∈ nodeSets V, ∃ F ∈ families V, ∃ y ∈ curves V,
    ∃ d ∈ Z, w = pos k S T F y d ∧ ∃ S₀ ∈ nodeSets V, z₀ = pos k S₀ T F y d ∧
    ∃ S₁ ∈ nodeSets V, ∃ T₁ ∈ nodeSets V, ∃ F₁ ∈ families V, ∃ y₁ ∈ curves V, ∃ d₁ ∈ Z,
      z₁ = pos (insert k k) S₁ T₁ F₁ y₁ d₁ ∧ R k (code T F y d) (code T₁ F₁ y₁ d₁) ∧
      Splits V S F y S₀ S₁ F₁ y₁ ∧ AtLevel V L Z (insert n n) z₀ ∧ AtLevel V L Z (insert n n) z₁

private theorem definable_isCone : Definable3 V fun C T s ↦ C = subtreeAt T s := by
  have h : Definable3 V fun C T s ↦ (∀ v ∈ C, v ∈ T ∧ (v ⊆ s ∨ s ⊆ v)) ∧
      ∀ v ∈ T, v ⊆ s ∨ s ⊆ v → v ∈ C := by zfdef
  refine h.of_iff fun _ _ ↦ ⟨fun ⟨h, h'⟩ ↦ ZFSet.ext fun v ↦ ⟨fun hv ↦
    ZFSet.mem_sep.mpr (h v hv), fun hv ↦ h' v (ZFSet.mem_sep.mp hv).1 (ZFSet.mem_sep.mp hv).2⟩,
      fun h ↦ ?_⟩
  rw [h]
  exact ⟨fun _ hv ↦ ZFSet.mem_sep.mp hv, fun _ hv h ↦ ZFSet.mem_sep.mpr ⟨hv, h⟩⟩

private theorem definable_atLevel (hL : L ∈ V) (hZ : Z ∈ V) : Definable2 V (AtLevel V L Z) := by
  have h₁ := nodeSets_mem (V := V)
  have h₂ := families_mem (V := V)
  have h₃ := curves_mem (V := V)
  have hb : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  have h := definable_isCone (V := V)
  unfold AtLevel IsConeAt
  zfdef [h]

private theorem definable_move (hL : L ∈ V) (hZ : Z ∈ V) (hR : Definable3 V R) :
    DefinablePred V fun ρ ↦ Move V L Z R (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  have h₁ := nodeSets_mem (V := V)
  have h₂ := families_mem (V := V)
  have h₃ := curves_mem (V := V)
  have h := definable_atLevel hL hZ
  have hbr := definable_branch (V := V)
  have key (S F y S₀ S₁ F₁ y₁ : ZFSet.{u}) : Splits V S F y S₀ S₁ F₁ y₁ ↔ S₀ ⊆ S ∧ S₁ ⊆ S ∧
      F ⊆ F₁ ∧ ¬y₁ = y ∧ (∀ b ∈ F, Branch b y → ¬Branch b y₁) ∧
        ∃ m ∈ ZFSet.omega.{u}, ∀ v ∈ S₀, v ∈ S₁ → dom v ⊆ m :=
    ⟨fun h ↦ ⟨h.left, h.right, h.family, h.ne, h.avoid, h.apart⟩,
      fun ⟨a, b, c, d, e, f⟩ ↦ ⟨a, b, c, d, e, f⟩⟩
  unfold Move
  simp only [key]
  zfdef [h, hR, hbr]

/-- The set of positions. -/
private noncomputable def positions (V : Set ZFSet.{u}) [TransitiveModel V] (Z : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.prod ZFSet.omega (ZFSet.prod (nodeSets V) (ZFSet.prod (ZFSet.prod (nodeSets V) (families V))
    (ZFSet.prod (curves V) Z)))

private theorem positions_mem (hZ : Z ∈ V) : positions V Z ∈ V :=
  prod_mem omega_mem (prod_mem nodeSets_mem
    (prod_mem (prod_mem nodeSets_mem families_mem) (prod_mem curves_mem hZ)))

private theorem pos_mem : pos k S T' F' y₀ d ∈ positions V Z ↔ k ∈ ZFSet.omega ∧ S ∈ nodeSets V ∧
    T' ∈ nodeSets V ∧ F' ∈ families V ∧ y₀ ∈ curves V ∧ d ∈ Z := by
  simp only [positions, pos, code, ZFSet.pair_mem_prod, and_assoc]

/-- Each position has two successors. -/
private theorem exists_move {T F y : ZFSet.{u}} (h : States V L Z) (hs : Steps L R) {n : ℕ}
    (hx : code T F y d ∈ L) (hk : k ∈ ZFSet.omega) (hS : IsConeAt (zfNat n) S T y) :
    ∃ z₀ ∈ positions V Z, ∃ z₁ ∈ positions V Z,
      Move V L Z R (zfNat n) (pos k S T F y d) z₀ z₁ := by
  obtain ⟨s, hsB, hsy, -, rfl⟩ := hS
  have hc := mem_iff.mp (h.cond hx)
  have hp := h.point hx
  have hyf := isFunction_of_isFunc hp
  have hTB := hc.2.1.2.1
  have hmem {T F y d} (hx : code T F y d ∈ L) : T ∈ nodeSets V ∧ F ∈ families V ∧ y ∈ curves V ∧
      d ∈ Z := by
    obtain ⟨T', F', y', d', hd, he⟩ := h.sub _ hx
    obtain ⟨-, -, -, rfl⟩ := code_inj he
    exact ⟨(parts_mem (h.cond hx)).1, (parts_mem (h.cond hx)).2, mem_curves (h.curve hx)
      (h.point hx), hd⟩
  have hcone {T F y d s} (hx : code T F y d ∈ L) (hs : s ∈ rndBinSeqs.{u}) (hsy : s ⊆ y) :
      subtreeAt T s ∈ nodeSets V :=
    ((mem_iff.mp (h.cond hx)).2.subtree (h.branch hx s hs hsy)).mem_nodeSets
  obtain ⟨T₁, F₁, y₁, d₁, hx₁, hR, hT₁, hF₁, ⟨u, hu, hsu, hny, huT⟩, hav⟩ :=
    hs k hk T F y d hx s hsB hsy
  have huB := hTB hu
  obtain ⟨m, hm, -⟩ := exists_isFunc_of_mem_rndBinSeqs huB
  obtain ⟨s₀, hs₀, hs₀y, hd₀⟩ := exists_node hp (max m (n + 1))
  obtain ⟨s₁, hs₁, hs₁y, hd₁⟩ := exists_node (h.point hx₁) (n + 1)
  have hms : dom u ⊆ dom s₀ := hm ▸ hd₀ ▸ zfNat_subset_iff.mpr (le_max_left _ _)
  have hss₀ : s ⊆ s₀ := node_subset hyf hsB hsy hs₀y
    fun _ h ↦ hms (finSeqs_subset_dom_of_subset hsu h)
  have hT₁B := (mem_iff.mp (h.cond hx₁)).2.1.2.1
  have hin {x : ZFSet.{u}} (hx : x ∈ zfNat (n + 1)) : x ∈ zfNat (max m (n + 1)) :=
    zfNat_subset_iff.mpr (le_max_right _ _) hx
  have hsucc : insert (zfNat.{u} n) (zfNat n) = zfNat (n + 1) := rfl
  obtain ⟨h1, h2, h3, h4⟩ := hmem hx
  obtain ⟨h5, h6, h7, h8⟩ := hmem hx₁
  have hk' : insert k k ∈ ZFSet.omega := ZFSet.omega_succ hk
  refine ⟨_, pos_mem.mpr ⟨hk, hcone hx hs₀ hs₀y, h1, h2, h3, h4⟩, _,
    pos_mem.mpr ⟨hk', hcone hx₁ hs₁ hs₁y, h5, h6, h7, h8⟩,
    k, hk, _, hcone hx hsB hsy, T, h1, F, h2, y, h3, d, h4, rfl, _, hcone hx hs₀ hs₀y, rfl, _,
    hcone hx₁ hs₁ hs₁y, T₁, h5, F₁, h6, y₁, h7, d₁, h8, rfl, hR,
    ⟨fun v hv ↦ ?_, fun v hv ↦ ?_, hF₁, ?_, hav, ?_⟩,
    ⟨k, hk, _, hcone hx hs₀ hs₀y, T, h1, F, h2, y, h3, d, h4, rfl, hx, s₀, hs₀, hs₀y, ?_, rfl⟩,
    ⟨_, hk', _, hcone hx₁ hs₁ hs₁y, T₁, h5, F₁, h6, y₁, h7, d₁, h8, rfl, hx₁, s₁, hs₁, hs₁y, ?_,
      rfl⟩⟩
  · obtain ⟨hv, h' | h'⟩ := ZFSet.mem_sep.mp hv
    · exact ZFSet.mem_sep.mpr ⟨hv, node_comparable (finSeqs_isFunction (node_fin hs₀)) (hTB hv)
        hsB h' hss₀⟩
    · exact ZFSet.mem_sep.mpr ⟨hv, .inr fun _ h ↦ h' (hss₀ h)⟩
  · have hv := (ZFSet.mem_sep.mp hv).1
    refine ZFSet.mem_sep.mpr ⟨hT₁ hv, ?_⟩
    rcases huT v hv with h' | h'
    · exact node_comparable (finSeqs_isFunction (node_fin huB)) (hT₁B hv) hsB h' hsu
    · exact .inr fun _ h ↦ h' (hsu h)
  · rintro rfl
    obtain ⟨t, ht, hty, hd⟩ := exists_node hp m
    exact hny fun _ h' ↦ hty (subset_of_comparable huB ht (huT t (h.branch hx₁ t ht hty)).symm
      (hm ▸ hd ▸ fun _ h ↦ h) h')
  · refine ⟨_, zfNat_mem_omega (max m (n + 1)), fun v hv hv₁ ↦ ?_⟩
    obtain ⟨hvT, h' | h'⟩ := ZFSet.mem_sep.mp hv
    · exact hd₀ ▸ finSeqs_subset_dom_of_subset h'
    · have huv := subset_of_comparable huB (hTB hvT) (huT v (ZFSet.mem_sep.mp hv₁).1).symm
        fun _ h ↦ finSeqs_subset_dom_of_subset h' (hms h)
      exact (hny fun _ h ↦ hs₀y (node_subset (finSeqs_isFunction (node_fin (hTB hvT))) huB huv h'
        hms h)).elim
  · rw [hsucc, hd₀]
    exact fun _ h ↦ hin h
  · rw [hsucc, hd₁]

/-- Every condition with a branch is a condition around this branch, if there are no
requirements. -/
private theorem ray_of_branch {T F y : ZFSet.{u}} (hc : ZFSet.pair T F ∈ (promisePoset V).P)
    (hy : IsPoint y) (hb : Branch T y) :
    Ray V (promisePoset V).P (ZFSet.prod ZFSet.omega (promisePoset V).P) T F y := by
  have hT := (mem_iff.mp hc).2.1
  refine ⟨hc, hy, hb, fun u hu _ ↦ ?_, fun t ht hty ↦ ?_, fun n hn t ht hty ↦ ?_⟩
  · have h := cone_le hc hu
    exact ⟨_, (parts_mem h.mem_left).1, F, (parts_mem h.mem_left).2, h.mem_left,
      ZFSet.mem_sep.mpr ⟨hu, .inl fun _ h ↦ h⟩, h, fun v hv ↦ (ZFSet.mem_sep.mp hv).2⟩
  · obtain ⟨s, -, hts, h0, h1⟩ := hT.exists_split (hb t ht hty)
    by_contra hno
    push Not at hno
    exact empty_ne_zfNat_one ((isFunction_of_isFunc hy).2 _ _ _
      (hno _ h0 (fun _ h ↦ subset_snoc _ _ (hts h)) (mem_snoc.mpr (.inl rfl)))
      (hno _ h1 (fun _ h ↦ subset_snoc _ _ (hts h)) (mem_snoc.mpr (.inl rfl))))
  · have h := cone_le hc (hb t ht hty)
    exact ⟨t, ht, fun _ h ↦ h, hty, _, h.mem_left, ZFSet.pair_mem_prod.mpr ⟨hn, h.mem_left⟩,
      .refl h.mem_left⟩

/-- **Fusion along definable steps.** If there are steps from each state to states in late parts of
its tree, then below each state there is a condition which follows runs of steps. -/
theorem exists_follows {T₀ F₀ : ZFSet.{u}} (h : States V L Z) (hR : Definable3 V R)
    (hs : Steps L R) (h₀ : code T₀ F₀ y₀ d₀ ∈ L) :
    ∃ S F A, (promisePoset V).Le (ZFSet.pair S F) (ZFSet.pair T₀ F₀) ∧
      Follows V L R (code T₀ F₀ y₀ d₀) S F A := by
  have hLV := h.mem
  have hZ := h.data
  have hN := nodeSets_mem (V := V)
  have hFa := families_mem (V := V)
  have hCu := curves_mem (V := V)
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hPV := (promisePoset V).P_mem
  obtain ⟨T', F', y', d', hd', he⟩ := h.sub _ h₀
  obtain ⟨rfl, rfl, rfl, rfl⟩ := code_inj he
  have hc₀ := h.cond h₀
  have h0T : (∅ : ZFSet.{u}) ∈ T₀ := (mem_iff.mp hc₀).2.1.2.2.1
  have hl₀ := cone_le hc₀ h0T
  have h1 := parts_mem hc₀
  have h2 := mem_curves (h.curve h₀) (h.point h₀)
  have h3 := (parts_mem hl₀.mem_left).1
  obtain ⟨s, hs0, hst, Lw, hLw, hLwi⟩ := exists_doubling (positions_mem (V := V) hZ)
    (definable_move hLV hZ hR) (I := fun n w ↦ AtLevel V L Z (zfNat n) w)
    (x₀ := pos (zfNat 0) (subtreeAt T₀ ∅) T₀ F₀ y₀ d₀)
    (pos_mem.mpr ⟨zfNat_mem_omega 0, h3, h1.1, h1.2, h2, hd'⟩)
    ⟨_, zfNat_mem_omega 0, _, h3, T₀, h1.1, F₀, h1.2, y₀, h2, d₀, hd', rfl, h₀, ∅,
      empty_mem_rndBinSeqs, ZFSet.empty_subset _, ZFSet.empty_subset _, rfl⟩
    (fun n x _ hx ↦ by
      obtain ⟨k, hk, S, -, T, -, F, -, y, -, d, -, rfl, hxL, hcone⟩ := hx
      exact exists_move h hs hxL hk hcone)
    fun n x z₀ z₁ _ hm ↦ by
      obtain ⟨k, -, S, -, T, -, F, -, y, -, d, -, -, S₀, -, -, S₁, -, T₁, -, F₁, -, y₁, -, d₁, -,
        -, -, -, hm⟩ := hm
      exact hm
  choose k hk S hSN T hT F hF y hy d hd he hxL hcone using fun σ ↦ (hst σ).2.1
  let x (σ : List Bool) : ZFSet.{u} := code (T σ) (F σ) (y σ) (d σ)
  have hstep (σ) : (k (false :: σ) = k σ ∧ x (false :: σ) = x σ ∧ F (false :: σ) = F σ ∧
      y (false :: σ) = y σ) ∧ k (true :: σ) = insert (k σ) (k σ) ∧
      R (k σ) (x σ) (x (true :: σ)) ∧
      Splits V (S σ) (F σ) (y σ) (S (false :: σ)) (S (true :: σ)) (F (true :: σ))
        (y (true :: σ)) := by
    obtain ⟨k', -, S', -, T', -, F', -, y', -, d', -, e₁, S₀, -, e₂, S₁, -, T₁, -, F₁, -, y₁, -,
      d₁, -, e₃, hR, hsp, -⟩ := (hst σ).2.2
    obtain ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩ := pos_inj ((he σ).symm.trans e₁)
    obtain ⟨h4, rfl, h5, h6, h7, h8⟩ := pos_inj ((he (false :: σ)).symm.trans e₂)
    obtain ⟨h9, rfl, rfl, rfl, rfl, rfl⟩ := pos_inj ((he (true :: σ)).symm.trans e₃)
    exact ⟨⟨h4, by simp only [x, h5, h6, h7, h8], h6, h7⟩, h9, hR, hsp⟩
  have hbr (σ) : Branch (S σ) (y σ) := by
    obtain ⟨t, ht, hty, -, hS⟩ := hcone σ
    exact fun v hv hvy ↦ hS ▸ ZFSet.mem_sep.mpr ⟨h.branch (hxL σ) v hv hvy,
      node_comparable (isFunction_of_isFunc (h.point (hxL σ))) hv ht hvy hty⟩
  have hle (σ) : (promisePoset V).Le (ZFSet.pair (S σ) (F σ)) (ZFSet.pair (T σ) (F σ)) := by
    obtain ⟨t, ht, hty, -, hS⟩ := hcone σ
    exact hS ▸ cone_le (h.cond (hxL σ)) (h.branch (hxL σ) t ht hty)
  let Lc := ZFSet.pairSep (fun n c ↦ ∃ k ∈ ZFSet.omega.{u}, ∃ S ∈ nodeSets V, ∃ T ∈ nodeSets V,
    ∃ F ∈ families V, ∃ y ∈ curves V, ∃ d ∈ Z, ZFSet.pair n (pos k S T F y d) ∈ Lw ∧
      c = code S F y (ZFSet.pair S F)) ZFSet.omega
    (ZFSet.prod (ZFSet.prod (nodeSets V) (families V)) (ZFSet.prod (curves V) (promisePoset V).P))
  have hLc : Lc ∈ V := pairSep_mem (by zfdef) hω
    (prod_mem (prod_mem hN hFa) (prod_mem hCu hPV))
  have H : StateTree V (promisePoset V).P (ZFSet.prod ZFSet.omega (promisePoset V).P) (S []) (F [])
      Lc S F y fun σ ↦ ZFSet.pair (S σ) (F σ) := by
    refine ⟨.refl (hle []).mem_left, fun σ ↦ ?_, fun σ ↦ (hstep σ).2.2.2, fun σ ↦ (hstep σ).1.2.2.2,
      fun σ ↦ (hstep σ).1.2.2.1, hLc, fun n c ↦ ⟨fun hc ↦ ?_, ?_⟩⟩
    · obtain ⟨t, ht, hty, hd, hS⟩ := hcone σ
      exact ⟨ray_of_branch (hle σ).mem_left (h.point (hxL σ)) (hbr σ), h.curve (hxL σ),
        ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, (hle σ).mem_left⟩, .refl (hle σ).mem_left,
        t, ht, hty, hd, fun v hv ↦ (ZFSet.mem_sep.mp (hS ▸ hv)).2⟩
    · obtain ⟨_, -, _, -, hp, k', -, S', -, T', -, F', -, y', -, d', -, hw, rfl⟩ :=
        ZFSet.mem_pairSep.mp hc
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨σ, hl, hσ⟩ := (hLwi _ _).mp hw
      obtain ⟨-, rfl, -, rfl, rfl, -⟩ := pos_inj ((he σ).symm.trans hσ)
      exact ⟨σ, hl, rfl⟩
    · rintro ⟨σ, rfl, rfl⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega _, _, ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hSN σ, hF σ⟩, ZFSet.pair_mem_prod.mpr ⟨hy σ, (hle σ).mem_left⟩⟩,
          rfl, k σ, hk σ, _, hSN σ, _, hT σ, _, hF σ, _, hy σ, _, hd σ,
            he σ ▸ (hLwi _ _).mpr ⟨σ, rfl, rfl⟩, rfl⟩
  obtain ⟨Q, X, hQ⟩ := H.exists_fused
  have ht := H.thin_fused hQ
  have hXm (σ) : ZFSet.pair (S σ) (F σ) ∈ X := (hQ.mem_set _).mpr ⟨σ, rfl⟩
  have hdown (σ) {W : ZFSet.{u}} (hW : W ⊆ S σ) (h : Thin V (cuts V X) W) : Thin V (F σ) W :=
    Thin.of_cuts (hXm σ) (H.thin σ).1 (H.thin σ).2 hW h
  have hQS : Q ⊆ S [] := fun u hu ↦ by
    obtain ⟨σ, hl, h⟩ := ((hQ.mem_tree u).mp hu).2 0
    exact List.length_eq_zero_iff.mp hl ▸ h
  obtain ⟨-, hS0, hT0, hF0, hy0, hd0⟩ := pos_inj ((he []).symm.trans hs0)
  let A := ZFSet.sep (fun w ↦ ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair n w ∈ Lw) (positions V Z)
  have hA (w) : w ∈ A ↔ ∃ σ, s σ = w := by
    refine ZFSet.mem_sep.trans ⟨fun ⟨_, n, hn, hw⟩ ↦ ?_, ?_⟩
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨σ, -, hσ⟩ := (hLwi _ _).mp hw
      exact ⟨σ, hσ⟩
    · rintro ⟨σ, rfl⟩
      exact ⟨(hst σ).1, _, zfNat_mem_omega σ.length, (hLwi _ _).mpr ⟨σ, rfl, rfl⟩⟩
  have hAi {k' C x' : ZFSet.{u}} (hw : ZFSet.pair k' (ZFSet.pair C x') ∈ A) :
      ∃ σ, k' = k σ ∧ C = S σ ∧ x' = x σ := by
    obtain ⟨σ, hσ⟩ := (hA _).mp hw
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp (hσ.symm.trans (he σ))
    exact ⟨σ, h1, ZFSet.pair_inj.mp h2⟩
  have hrep (σ) (j : ℕ) : k (List.replicate j false ++ σ) = k σ ∧
      x (List.replicate j false ++ σ) = x σ := by
    induction j with
    | zero => exact ⟨rfl, rfl⟩
    | succ j ih =>
      have h := (hstep (List.replicate j false ++ σ)).1
      exact ⟨h.1.trans ih.1, h.2.1.trans ih.2⟩
  have hpV := positions_mem (V := V) hZ
  refine ⟨Q, cuts V X, A, ?_, sep_mem_of_definable (by zfdef) hpV,
    ⟨S [], (hA _).mpr ⟨[], ?_⟩, hQS⟩, fun {k' C x'} hw ↦ ?_, fun {k' C T' F' y' d'} hw ↦ ?_,
    fun {k' C T' F' y' d'} hw W hW hWt ↦ ?_, fun {k' C x'} hw W hWs hWQ hWC ↦ ?_⟩
  · have h1 : (promisePoset V).Le (ZFSet.pair Q (cuts V X)) (ZFSet.pair (S []) (F [])) :=
      le_iff.mpr ⟨⟨hQ.rows, ht⟩, H.thin [], hQS, fun W hW h ↦ hdown [] (fun _ h ↦ hQS (hW h)) h⟩
    have h2 := h1.trans (hle [])
    rwa [hT0, hF0] at h2
  · rw [hs0, hS0]
  · obtain ⟨σ, -, -, rfl⟩ := hAi hw
    exact hxL σ
  · obtain ⟨σ, -, rfl, hx⟩ := hAi hw
    obtain ⟨rfl, -, -, -⟩ := code_inj hx
    exact (le_iff.mp (hle σ)).2.2.1
  · obtain ⟨σ, -, rfl, hx⟩ := hAi hw
    obtain ⟨-, rfl, -, -⟩ := code_inj hx
    exact hdown σ hW hWt
  · obtain ⟨σ, hk', rfl, rfl⟩ := hAi hw
    obtain ⟨j, u, hu, hsub⟩ := H.exists_successor hQ hWs hWQ hWC
    obtain ⟨-, h4, h5, -⟩ := hstep (List.replicate j false ++ σ)
    rw [(hrep σ j).1, ← hk'] at h4 h5
    rw [(hrep σ j).2] at h5
    refine ⟨u, hu, _, _, (hA _).mpr ⟨true :: (List.replicate j false ++ σ), ?_⟩, h5, hsub⟩
    rw [he, h4]
    rfl

end TopologyByExample.Forcing.PartitionPromise
