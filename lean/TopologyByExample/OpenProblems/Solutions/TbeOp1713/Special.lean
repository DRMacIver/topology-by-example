/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1713.Ladder

/-!
# The walk tree `T(ρ₁)` of the C-sequence `C` is special

For the C-sequence `C` of `TopologyByExample.SpecialWalk.C` and either way of counting
(`s = true`: Todorčević's `ρ₁`; `s = false`: counting `α` itself), the tree of restrictions
`ρ(·, δ) ↾ γ` (`γ ≤ δ`) admits a colouring by natural numbers that is injective on strictly
comparable nodes (`col_ne`).

* `lad_zero_ne` is the case `µ = ω` of Inamdar–Rinot's Lemma 6.4 (arXiv:2410.08757): for
  `γ < δ` in `D` with `ρ(·, γ) = ρ(·, δ)` below `γ`, the least points of `C γ` and `C δ` differ.
  The proof follows the source.
* `countable_level`: every level of the tree is countable (from coherence).
* `code`: each node is coded by a finite list of natural numbers, following a descending path
  through the tree: through the immediate predecessor at successor levels; at levels in `D`, to a
  level bounding the least point of the ladder and the disagreement with `ρ(·, γ)`, recording
  these data; at other limit levels, to the level `F₀ γ`, recording the node in a countable set.
  `code_ne`: strictly comparable nodes have different codes. This coding argument replaces the
  source's Lemma 2.8 and Todorčević's Fact 2.6 and is the agents' own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Order Ordinal

namespace TopologyByExample.SpecialWalk

open OmegaOne Walks

variable (s : Bool)

/-! ### The analogue of Inamdar–Rinot's Lemma 6.4 -/

/-- The walk to a point of a ladder takes one step. -/
theorem rho_lad (γ : OmegaOne) (hγ : IsLim γ) (k : ℕ) :
    rho s C (lad γ k) γ = cnt s C γ (lad γ k) := by
  have hlt : lad γ k < γ := lad_lt hγ k
  have hmem : lad γ k ∈ C γ := by rw [C_of_isLim hγ]; exact mem_range_self k
  rw [rho_of_lt s isLadder_C hlt, next_eq isLadder_C hlt hmem le_rfl fun _ _ h ↦ h, rho_self,
    max_eq_left (Nat.zero_le _)]

theorem rho_lad_le (γ : OmegaOne) (hγ : IsLim γ) (k : ℕ) : rho s C (lad γ k) γ ≤ k + 1 := by
  rw [rho_lad s γ hγ k]
  have h1 := cnt_le_succ isLadder_C (lad_lt hγ k) s
  have h2 := ncard_inter_Iio_lad hγ k
  omega

/-- If the ladders of `γ, δ ∈ D` agree below `k` and `lad γ k < lad δ k`, then the walk from `δ`
to `lad γ k` has more than `k + 1` points. -/
theorem lt_rho_of_agree {γ δ : OmegaOne} (hγ : γ ∈ D) (hδ : δ ∈ D) {k : ℕ}
    (hagree : ∀ j < k, lad γ j = lad δ j) (hlt : lad γ k < lad δ k) :
    k + 1 < rho s C (lad γ k) δ := by
  have hlδ : IsLim δ := isLim_of_mem_D hδ
  set a := lad γ k
  set b := lad δ k
  have hbδ : b < δ := lad_lt hlδ k
  have haδ : a < δ := hlt.trans hbδ
  have hbmem : b ∈ C δ := by rw [C_of_isLim hlδ]; exact mem_range_self k
  have hnext : next C a δ = b := by
    refine next_eq isLadder_C haδ hbmem hlt.le fun d hd had ↦ ?_
    rw [C_of_isLim hlδ] at hd
    obtain ⟨i, rfl⟩ := hd
    rcases lt_or_ge i k with hik | hik
    · rw [← hagree i hik] at had
      exact absurd ((lad_strictMono γ) hik) (not_lt.2 had)
    · exact (lad_strictMono δ).monotone hik
  have hZ : b ∈ Z k := lad_mem_Z hδ k
  have hω : ω ≤ toOrd a := omega_le_of_mem_Z (lad_mem_Z hγ k)
  have h1 : k + 3 ≤ (C b ∩ Iio a).ncard := le_ncard_inter_Iio hZ hω hlt
  have h2 : (C b ∩ Iio a).ncard ≤ cnt s C b a := cnt_true_le isLadder_C hlt s
  have h3 : cnt s C b a ≤ rho s C a b := cnt_le_rho s isLadder_C hlt
  have h4 : rho s C a b ≤ rho s C a δ := hnext ▸ rho_next_le s isLadder_C haδ
  omega

/-- **Lemma 6.4 analogue.** -/
theorem lad_zero_ne {γ δ : OmegaOne} (hγ : γ ∈ D) (hδ : δ ∈ D) (hγδ : γ < δ)
    (hcoh : ∀ ξ < γ, rho s C ξ γ = rho s C ξ δ) : lad γ 0 ≠ lad δ 0 := by
  classical
  intro h0
  have hlγ : IsLim γ := isLim_of_mem_D hγ
  have hlδ : IsLim δ := isLim_of_mem_D hδ
  have hex : ∃ n, lad γ n ≠ lad δ n := by
    obtain ⟨n, hn⟩ := exists_lt_lad hγδ
    exact ⟨n, fun h ↦ absurd (h ▸ lad_lt hlγ n) (not_lt.2 hn.le)⟩
  set k := Nat.find hex
  have hk : lad γ k ≠ lad δ k := Nat.find_spec hex
  have hagree : ∀ j < k, lad γ j = lad δ j := fun j hj ↦ not_not.1 (Nat.find_min hex hj)
  rcases lt_or_gt_of_ne hk with hlt | hlt
  · have h1 := lt_rho_of_agree s hγ hδ hagree hlt
    have h2 := rho_lad_le s γ hlγ k
    have h3 := hcoh (lad γ k) (lad_lt hlγ k)
    omega
  · have h1 := lt_rho_of_agree s hδ hγ (fun j hj ↦ (hagree j hj).symm) hlt
    have h2 := rho_lad_le s δ hlδ k
    have h3 := hcoh (lad δ k) (hlt.trans (lad_lt hlγ k))
    omega

/-! ### Nodes of the walk tree -/

/-- Nodes: a level together with a function on the points below it. -/
abbrev Node : Type := Σ γ : OmegaOne, (Iio γ → ℕ)

/-- The value of a node at `ξ` (`0` at or above its level). -/
def ev (x : Node) (ξ : OmegaOne) : ℕ := if h : ξ < x.1 then x.2 ⟨ξ, h⟩ else 0

/-- The node of `ρ(·, δ)` at level `γ`. -/
noncomputable def nd (δ γ : OmegaOne) : Node := ⟨γ, fun ξ ↦ rho s C ξ.val δ⟩

/-- The walk tree `T(ρ)`: the nodes `ρ(·, δ) ↾ γ` with `γ ≤ δ`. -/
def T : Set Node := {x | ∃ δ, x.1 ≤ δ ∧ ∀ ξ : Iio x.1, x.2 ξ = rho s C ξ.val δ}

/-- The restriction of a node to level `μ`. -/
def res (x : Node) (μ : OmegaOne) : Node := ⟨μ, fun ξ ↦ ev x ξ.val⟩

/-- Strict comparability in the tree. -/
def Below (x y : Node) : Prop := x.1 < y.1 ∧ res y x.1 = x

theorem ev_mk (x : Node) (ξ : Iio x.1) : ev x ξ.val = x.2 ξ := by
  have h : ξ.val < x.1 := ξ.property
  simp [ev, h]

theorem node_ext {x y : Node} (h1 : x.1 = y.1) (h2 : ∀ ξ < x.1, ev x ξ = ev y ξ) : x = y := by
  obtain ⟨γ, f⟩ := x
  obtain ⟨γ', g⟩ := y
  simp only at h1
  subst h1
  congr 1
  funext ξ
  have := h2 ξ.val ξ.property
  rwa [ev_mk ⟨γ, f⟩ ξ, ev_mk ⟨γ, g⟩ ξ] at this

theorem ev_res (x : Node) {μ ξ : OmegaOne} (h : ξ < μ) : ev (res x μ) ξ = ev x ξ := by
  simp [ev, res, h]

theorem ev_of_below {x y : Node} (h : Below x y) (ξ : OmegaOne) (hξ : ξ < x.1) :
    ev x ξ = ev y ξ := by
  conv_lhs => rw [← h.2]
  exact ev_res y hξ

theorem ev_nd {δ γ ξ : OmegaOne} (h : ξ < γ) : ev (nd s δ γ) ξ = rho s C ξ δ := by
  simp [ev, nd, h]

theorem ev_of_mem_T {x : Node} (hx : x ∈ T s) :
    ∃ δ, x.1 ≤ δ ∧ ∀ ξ < x.1, ev x ξ = rho s C ξ δ := by
  obtain ⟨δ, hδ, h⟩ := hx
  exact ⟨δ, hδ, fun ξ hξ ↦ by rw [ev, dite_eq_left hξ]; exact h ⟨ξ, hξ⟩⟩

theorem nd_mem_T {δ γ : OmegaOne} (h : γ ≤ δ) : nd s δ γ ∈ T s := ⟨δ, h, fun _ ↦ rfl⟩

theorem res_res (x : Node) {a b : OmegaOne} (h : b ≤ a) : res (res x a) b = res x b :=
  node_ext rfl fun ξ hξ ↦ by
    change ξ < b at hξ
    rw [ev_res _ hξ, ev_res _ hξ, ev_res _ (lt_of_lt_of_le hξ h)]

theorem res_mem_T {x : Node} (hx : x ∈ T s) {μ : OmegaOne} (h : μ ≤ x.1) : res x μ ∈ T s := by
  obtain ⟨δ, hδ, hx'⟩ := ev_of_mem_T s hx
  refine ⟨δ, h.trans hδ, fun ξ ↦ ?_⟩
  change ev x ξ.val = _
  exact hx' ξ.val (lt_of_lt_of_le ξ.property h)

/-- Two restrictions of the same node are equal or comparable. -/
theorem below_or_eq_or_below (y : Node) (a b : OmegaOne) :
    Below (res y a) (res y b) ∨ res y a = res y b ∨ Below (res y b) (res y a) := by
  rcases lt_trichotomy a b with h | rfl | h
  · exact Or.inl ⟨h, res_res y h.le⟩
  · exact Or.inr (Or.inl rfl)
  · exact Or.inr (Or.inr ⟨h, res_res y h.le⟩)

theorem below_res {x : Node} {μ : OmegaOne} (h : μ < x.1) : Below (res x μ) x := by
  refine ⟨h, node_ext rfl fun ξ hξ ↦ rfl⟩

theorem Below.trans {x y z : Node} (h1 : Below x y) (h2 : Below y z) : Below x z := by
  refine ⟨h1.1.trans h2.1, ?_⟩
  rw [← res_res z h1.1.le, h2.2, h1.2]

/-! ### Countability of levels -/

/-- Every level of the tree is countable. -/
theorem countable_level (γ : OmegaOne) : {x | x ∈ T s ∧ x.1 = γ}.Countable := by
  classical
  -- a node is determined by its finitely many disagreements with `ρ(·, x.1)`
  set dis : Node → Set OmegaOne := fun x ↦ {ξ | ξ < x.1 ∧ ev x ξ ≠ rho s C ξ x.1}
  have key : ∀ x ∈ T s, (dis x).Finite := by
    intro x hx
    obtain ⟨δ, hδ, hx'⟩ := ev_of_mem_T s hx
    refine (finite_rho_ne s isLadder_C δ x.1 hδ).subset fun ξ ⟨hξ, hne⟩ ↦ ⟨hξ, fun h ↦ hne ?_⟩
    rw [hx' ξ hξ, h]
  let F : Node → Set (OmegaOne × ℕ) := fun x ↦ (fun ξ ↦ (ξ, ev x ξ)) '' dis x
  have memF : ∀ x ∈ T s, ∀ η n, (η, n) ∈ F x ↔ (η ∈ dis x ∧ ev x η = n) := by
    intro x _ η n
    simp only [F, mem_image, Prod.mk.injEq]
    constructor
    · rintro ⟨η', hη', rfl, rfl⟩; exact ⟨hη', rfl⟩
    · rintro ⟨hη, rfl⟩; exact ⟨η, hη, rfl, rfl⟩
  have hmaps : MapsTo F {x | x ∈ T s ∧ x.1 = γ}
      {t | t.Finite ∧ t ⊆ Iio γ ×ˢ (univ : Set ℕ)} := by
    rintro x ⟨hx, hxγ⟩
    refine ⟨(key x hx).image _, ?_⟩
    rintro _ ⟨ξ, hξ, rfl⟩
    exact ⟨hxγ ▸ hξ.1, mem_univ _⟩
  refine hmaps.countable_of_injOn ?_
    (countable_ofPred_finite_subset ((countable_Iio γ).prod countable_univ))
  · intro x hx y hy hxy
    have hγ : x.1 = y.1 := hx.2.trans hy.2.symm
    refine node_ext hγ fun ξ hξx ↦ ?_
    have hξy : ξ < y.1 := hγ ▸ hξx
    by_cases hdx : ξ ∈ dis x
    · have hmem : (ξ, ev x ξ) ∈ F x := (memF x hx.1 _ _).2 ⟨hdx, rfl⟩
      rw [hxy, memF y hy.1] at hmem
      exact hmem.2.symm
    · by_contra hne
      have hdy : ξ ∈ dis y := by
        refine ⟨hξy, fun h ↦ hdx ⟨hξx, fun h' ↦ hne ?_⟩⟩
        rw [h', h, hγ]
      have hmem : (ξ, ev y ξ) ∈ F y := (memF y hy.1 _ _).2 ⟨hdy, rfl⟩
      rw [← hxy, memF x hx.1] at hmem
      exact hdx hmem.1

/-- The nodes of the tree at levels in a countable set form a countable set. -/
theorem countable_levels {S : Set OmegaOne} (hS : S.Countable) :
    {x | x ∈ T s ∧ x.1 ∈ S}.Countable := by
  have : {x | x ∈ T s ∧ x.1 ∈ S} ⊆ ⋃ γ ∈ S, {x | x ∈ T s ∧ x.1 = γ} := by
    rintro x ⟨hx, hxS⟩
    exact mem_biUnion hxS ⟨hx, rfl⟩
  exact (hS.biUnion fun γ _ ↦ countable_level s γ).mono this

/-! ### The code of a node -/

open Classical in
/-- The bound of the disagreement of a node `x` with `ρ(·, x.1)`. -/
noncomputable def bnd (x : Node) : OmegaOne :=
  if h : ∃ β < x.1, ∀ ξ < x.1, β ≤ ξ → ev x ξ = rho s C ξ x.1 then Classical.choose h else ⊥

theorem bnd_spec {x : Node} (hx : x ∈ T s) (hl : IsLim x.1) :
    bnd s x < x.1 ∧ ∀ ξ < x.1, bnd s x ≤ ξ → ev x ξ = rho s C ξ x.1 := by
  have hex : ∃ β < x.1, ∀ ξ < x.1, β ≤ ξ → ev x ξ = rho s C ξ x.1 := by
    obtain ⟨δ, hδ, hx'⟩ := ev_of_mem_T s hx
    have hfin := finite_rho_ne s isLadder_C δ x.1 hδ
    obtain ⟨a, ha⟩ := hl.1
    obtain ⟨β₀, hβ₀, hle⟩ := exists_lt_forall_le_of_finite (bot_le.trans_lt ha) hfin
      fun ξ hξ ↦ hξ.1
    obtain ⟨γ, h1, h2⟩ := hl.2 β₀ hβ₀
    refine ⟨succ β₀, (succ_le_of_lt h1).trans_lt h2, fun ξ hξ hβξ ↦ ?_⟩
    rw [hx' ξ hξ]
    by_contra hne
    exact absurd (hle ξ ⟨hξ, fun h ↦ hne h.symm⟩) (not_le.2 (succ_le_iff.1 hβξ))
  rw [bnd, dite_eq_left hex]
  exact Classical.choose_spec hex

open Classical in
/-- The immediate predecessor (when there is one). -/
noncomputable def pr (γ : OmegaOne) : OmegaOne := if h : ∃ α, α ⋖ γ then Classical.choose h else γ

theorem pr_covBy {γ : OmegaOne} (h : ∃ α, α ⋖ γ) : pr γ ⋖ γ := by
  rw [pr, dite_eq_left h]; exact Classical.choose_spec h

/-- The level reached from a level in `D`. -/
noncomputable def μD (x : Node) : OmegaOne := max (lad x.1 0) (bnd s x)

/-- The data recorded at a level in `D`. -/
noncomputable def dataD (x : Node) : OmegaOne × OmegaOne × Node :=
  (lad x.1 0, bnd s x, nd s x.1 (bnd s x))

/-- The countable set in which the data at level `μ` lie. -/
def SD (μ : OmegaOne) : Set (OmegaOne × OmegaOne × Node) :=
  {p | p.1 ≤ μ ∧ p.2.1 ≤ μ ∧ p.2.2 ∈ T s ∧ p.2.2.1 ∈ Iic μ}

theorem countable_SD (μ : OmegaOne) : (SD s μ).Countable :=
  ((countable_Iic μ).prod ((countable_Iic μ).prod (countable_levels s (countable_Iic μ)))).mono
    fun p (hp : p ∈ SD s μ) ↦ mem_prod.2 ⟨hp.1, mem_prod.2 ⟨hp.2.1,
      show p.2.2 ∈ {x | x ∈ T s ∧ x.1 ∈ Iic μ} from ⟨hp.2.2.1, hp.2.2.2⟩⟩⟩

/-- An injection of `SD μ` into `ℕ`. -/
noncomputable def ιD (μ : OmegaOne) : OmegaOne × OmegaOne × Node → ℕ :=
  Classical.choose (countable_iff_exists_injOn.1 (countable_SD s μ))

theorem ιD_injOn (μ : OmegaOne) : InjOn (ιD s μ) (SD s μ) :=
  Classical.choose_spec (countable_iff_exists_injOn.1 (countable_SD s μ))

/-- The countable set of nodes at limit levels outside `D` sent to `μ` by `F₀`. -/
def SN (μ : OmegaOne) : Set Node := {x | x ∈ T s ∧ x.1 ∈ {γ | IsLim γ ∧ γ ∉ D ∧ F₀ γ = μ}}

theorem countable_SN (μ : OmegaOne) : (SN s μ).Countable :=
  countable_levels s (countable_F₀_fibre μ)

/-- An injection of `SN μ` into `ℕ`. -/
noncomputable def ιN (μ : OmegaOne) : Node → ℕ :=
  Classical.choose (countable_iff_exists_injOn.1 (countable_SN s μ))

theorem ιN_injOn (μ : OmegaOne) : InjOn (ιN s μ) (SN s μ) :=
  Classical.choose_spec (countable_iff_exists_injOn.1 (countable_SN s μ))

open Classical in
/-- The label of the first step of the descending path from a node (`0`: no step). -/
noncomputable def tag (x : Node) : ℕ :=
  if x.1 = ⊥ then 0
  else if ∃ α, α ⋖ x.1 then Nat.pair 0 0 + 1
  else if x.1 ∈ D then Nat.pair 1 (ιD s (μD s x) (dataD s x)) + 1
  else Nat.pair 2 (ιN s (F₀ x.1) x) + 1

open Classical in
/-- The next node on the descending path. -/
noncomputable def nxt (x : Node) : Node :=
  if x.1 = ⊥ then x
  else if ∃ α, α ⋖ x.1 then res x (pr x.1)
  else if x.1 ∈ D then res x (μD s x)
  else res x (F₀ x.1)

/-- The code of a node: the labels along its descending path. -/
noncomputable def code : Node → List ℕ :=
  (InvImage.wf (fun x : Node ↦ x.1) wellFounded_lt).fix fun x IH ↦
    if h : tag s x ≠ 0 ∧ (nxt s x).1 < x.1 then tag s x :: IH (nxt s x) h.2 else []

theorem code_eq (x : Node) :
    code s x = if _ : tag s x ≠ 0 ∧ (nxt s x).1 < x.1 then tag s x :: code s (nxt s x) else [] :=
  (InvImage.wf (fun x : Node ↦ x.1) wellFounded_lt).fix_eq _ x

theorem tag_bot {x : Node} (h : x.1 = ⊥) : tag s x = 0 := by simp [tag, h]

theorem code_bot {x : Node} (h : x.1 = ⊥) : code s x = [] := by
  rw [code_eq, dite_eq_right (fun h' ↦ h'.1 (tag_bot s h))]

/-- Off `⊥`, the descending path takes a step down, inside the tree. -/
theorem nxt_spec {x : Node} (hx : x ∈ T s) (hb : x.1 ≠ ⊥) :
    tag s x ≠ 0 ∧ (nxt s x).1 < x.1 ∧ nxt s x = res x (nxt s x).1 := by
  rcases bot_or_covBy_or_isLim x.1 with h | ⟨α, hα⟩ | hl
  · exact absurd h hb
  · have he : ∃ α, α ⋖ x.1 := ⟨α, hα⟩
    simp only [tag, nxt, hb, he, ite_false, ite_true]
    exact ⟨by omega, (pr_covBy he).lt, rfl⟩
  · have hne : ¬ ∃ α, α ⋖ x.1 := fun ⟨α, hα⟩ ↦ not_isLim_of_covBy hα hl
    by_cases hD : x.1 ∈ D
    · simp only [tag, nxt, hb, hne, hD, ite_false, ite_true]
      exact ⟨by omega, max_lt (lad_lt hl 0) (bnd_spec s hx hl).1, rfl⟩
    · simp only [tag, nxt, hb, hne, hD, ite_false]
      exact ⟨by omega, F₀_lt hl hD, rfl⟩

theorem code_cons {x : Node} (hx : x ∈ T s) (hb : x.1 ≠ ⊥) :
    code s x = tag s x :: code s (nxt s x) := by
  have h := nxt_spec s hx hb
  rw [code_eq, dite_eq_left ⟨h.1, h.2.1⟩]

/-- **Separation.** Strictly comparable nodes with the same label take different steps. -/
theorem nxt_ne {x y : Node} (hx : x ∈ T s) (hy : y ∈ T s) (hxy : Below x y) (hb : x.1 ≠ ⊥)
    (htag : tag s x = tag s y) : nxt s x ≠ nxt s y := by
  intro hn
  have hyb : y.1 ≠ ⊥ := ne_bot_of_gt hxy.1
  have hlev : (nxt s x).1 = (nxt s y).1 := congrArg Sigma.fst hn
  -- the three kinds of steps
  rcases bot_or_covBy_or_isLim x.1 with h | ⟨α, hα⟩ | hlx
  · exact hb h
  · -- successor step at `x`
    have hex : ∃ α, α ⋖ x.1 := ⟨α, hα⟩
    have tx : tag s x = Nat.pair 0 0 + 1 := by simp [tag, hb, hex]
    rcases bot_or_covBy_or_isLim y.1 with h | ⟨β, hβ⟩ | hly
    · exact hyb h
    · have hey : ∃ α, α ⋖ y.1 := ⟨β, hβ⟩
      have hpx : (nxt s x).1 = pr x.1 := by simp [nxt, hb, hex, res]
      have hpy : (nxt s y).1 = pr y.1 := by simp [nxt, hyb, hey, res]
      have hc1 := pr_covBy hex
      have hc2 := pr_covBy hey
      rw [hpx, hpy] at hlev
      rw [hlev] at hc1
      exact hc2.2 hc1.lt hxy.1
    · have hney : ¬ ∃ α, α ⋖ y.1 := fun ⟨α, hα⟩ ↦ not_isLim_of_covBy hα hly
      by_cases hD : y.1 ∈ D
      · have ty : tag s y = Nat.pair 1 (ιD s (μD s y) (dataD s y)) + 1 := by
          simp [tag, hyb, hney, hD]
        rw [tx, ty, add_left_inj, Nat.pair_eq_pair] at htag
        omega
      · have ty : tag s y = Nat.pair 2 (ιN s (F₀ y.1) y) + 1 := by simp [tag, hyb, hney, hD]
        rw [tx, ty, add_left_inj, Nat.pair_eq_pair] at htag
        omega
  · have hnex : ¬ ∃ α, α ⋖ x.1 := fun ⟨α, hα⟩ ↦ not_isLim_of_covBy hα hlx
    rcases bot_or_covBy_or_isLim y.1 with h | ⟨β, hβ⟩ | hly
    · exact hyb h
    · have hey : ∃ α, α ⋖ y.1 := ⟨β, hβ⟩
      have ty : tag s y = Nat.pair 0 0 + 1 := by simp [tag, hyb, hey]
      by_cases hD : x.1 ∈ D
      · have tx : tag s x = Nat.pair 1 (ιD s (μD s x) (dataD s x)) + 1 := by
          simp [tag, hb, hnex, hD]
        rw [tx, ty, add_left_inj, Nat.pair_eq_pair] at htag
        omega
      · have tx : tag s x = Nat.pair 2 (ιN s (F₀ x.1) x) + 1 := by simp [tag, hb, hnex, hD]
        rw [tx, ty, add_left_inj, Nat.pair_eq_pair] at htag
        omega
    · have hney : ¬ ∃ α, α ⋖ y.1 := fun ⟨α, hα⟩ ↦ not_isLim_of_covBy hα hly
      by_cases hDx : x.1 ∈ D <;> by_cases hDy : y.1 ∈ D
      · -- both levels in `D`: the recorded data coincide, contradicting `lad_zero_ne`
        have tx : tag s x = Nat.pair 1 (ιD s (μD s x) (dataD s x)) + 1 := by
          simp [tag, hb, hnex, hDx]
        have ty : tag s y = Nat.pair 1 (ιD s (μD s y) (dataD s y)) + 1 := by
          simp [tag, hyb, hney, hDy]
        have hμx : (nxt s x).1 = μD s x := by simp [nxt, hb, hnex, hDx, res]
        have hμy : (nxt s y).1 = μD s y := by simp [nxt, hyb, hney, hDy, res]
        have hμ : μD s x = μD s y := hμx.symm.trans (hlev.trans hμy)
        rw [tx, ty, add_left_inj, Nat.pair_eq_pair] at htag
        have hbx := bnd_spec s hx hlx
        have hby := bnd_spec s hy hly
        have memx : dataD s x ∈ SD s (μD s y) := by
          rw [← hμ]
          exact ⟨le_max_left _ _, le_max_right _ _, nd_mem_T s hbx.1.le,
            (le_max_right _ _ : bnd s x ≤ μD s x)⟩
        have memy : dataD s y ∈ SD s (μD s y) :=
          ⟨le_max_left _ _, le_max_right _ _, nd_mem_T s hby.1.le,
            (le_max_right _ _ : bnd s y ≤ μD s y)⟩
        have hdata : dataD s x = dataD s y := ιD_injOn s _ memx memy (hμ ▸ htag.2)
        simp only [dataD, Prod.mk.injEq] at hdata
        obtain ⟨hlad, hbnd, hnd⟩ := hdata
        refine lad_zero_ne s hDx hDy hxy.1 (fun ξ hξ ↦ ?_) hlad
        rcases lt_or_ge ξ (bnd s x) with h1 | h1
        · have := congrArg (fun z ↦ ev z ξ) hnd
          rwa [ev_nd s h1, ev_nd s (hbnd ▸ h1)] at this
        · rw [← hbx.2 ξ hξ h1, ← hby.2 ξ (hξ.trans hxy.1) (hbnd ▸ h1)]
          exact ev_of_below hxy ξ hξ
      · have tx : tag s x = Nat.pair 1 (ιD s (μD s x) (dataD s x)) + 1 := by
          simp [tag, hb, hnex, hDx]
        have ty : tag s y = Nat.pair 2 (ιN s (F₀ y.1) y) + 1 := by simp [tag, hyb, hney, hDy]
        rw [tx, ty, add_left_inj, Nat.pair_eq_pair] at htag
        omega
      · have tx : tag s x = Nat.pair 2 (ιN s (F₀ x.1) x) + 1 := by simp [tag, hb, hnex, hDx]
        have ty : tag s y = Nat.pair 1 (ιD s (μD s y) (dataD s y)) + 1 := by
          simp [tag, hyb, hney, hDy]
        rw [tx, ty, add_left_inj, Nat.pair_eq_pair] at htag
        omega
      · -- both levels outside `D`: the recorded nodes coincide
        have tx : tag s x = Nat.pair 2 (ιN s (F₀ x.1) x) + 1 := by simp [tag, hb, hnex, hDx]
        have ty : tag s y = Nat.pair 2 (ιN s (F₀ y.1) y) + 1 := by simp [tag, hyb, hney, hDy]
        have hμx : (nxt s x).1 = F₀ x.1 := by simp [nxt, hb, hnex, hDx, res]
        have hμy : (nxt s y).1 = F₀ y.1 := by simp [nxt, hyb, hney, hDy, res]
        have hμ : F₀ x.1 = F₀ y.1 := hμx.symm.trans (hlev.trans hμy)
        rw [tx, ty, add_left_inj, Nat.pair_eq_pair] at htag
        have memx : x ∈ SN s (F₀ y.1) := ⟨hx, hlx, hDx, hμ⟩
        have memy : y ∈ SN s (F₀ y.1) := ⟨hy, hly, hDy, rfl⟩
        have := ιN_injOn s _ memx memy (hμ ▸ htag.2)
        exact absurd (congrArg Sigma.fst this) hxy.1.ne

/-- **Strictly comparable nodes have different codes.** -/
theorem code_ne : ∀ (γ : OmegaOne) (y : Node), y.1 = γ → y ∈ T s →
    ∀ x ∈ T s, Below x y → code s x ≠ code s y := by
  intro γ
  induction γ using WellFoundedLT.induction with
  | _ γ IH =>
  intro y hyγ hy x hx hxy hcode
  have hyb : y.1 ≠ ⊥ := ne_bot_of_gt hxy.1
  rw [code_cons s hy hyb] at hcode
  by_cases hxb : x.1 = ⊥
  · rw [code_bot s hxb] at hcode; exact List.cons_ne_nil _ _ hcode.symm
  rw [code_cons s hx hxb, List.cons.injEq] at hcode
  obtain ⟨htag, htail⟩ := hcode
  have hsx := nxt_spec s hx hxb
  have hsy := nxt_spec s hy hyb
  have hne := nxt_ne s hx hy hxy hxb htag
  have hmx : nxt s x ∈ T s := hsx.2.2 ▸ res_mem_T s hx hsx.2.1.le
  have hmy : nxt s y ∈ T s := hsy.2.2 ▸ res_mem_T s hy hsy.2.1.le
  -- both next nodes are restrictions of `y`
  have hrx : nxt s x = res y (nxt s x).1 :=
    calc nxt s x = res x (nxt s x).1 := hsx.2.2
      _ = res (res y x.1) (nxt s x).1 := by rw [hxy.2]
      _ = res y (nxt s x).1 := res_res y hsx.2.1.le
  have hry : nxt s y = res y (nxt s y).1 := hsy.2.2
  rcases below_or_eq_or_below y (nxt s x).1 (nxt s y).1 with h | h | h
  · rw [← hrx, ← hry] at h
    exact IH _ (hyγ ▸ hsy.2.1) (nxt s y) rfl hmy (nxt s x) hmx h htail
  · rw [← hrx, ← hry] at h
    exact hne h
  · rw [← hrx, ← hry] at h
    exact IH _ (hyγ ▸ hsx.2.1.trans hxy.1) (nxt s x) rfl hmx (nxt s y) hmy h htail.symm

/-- **Specialness.** A colouring of nodes by natural numbers, injective on strictly comparable
nodes of the walk tree. -/
noncomputable def col (x : Node) : ℕ := Encodable.encode (code s x)

theorem col_ne {γ₁ γ₂ δ₁ δ₂ : OmegaOne} (h12 : γ₁ < γ₂) (h1 : γ₁ ≤ δ₁) (h2 : γ₂ ≤ δ₂)
    (hagree : ∀ α < γ₁, rho s C α δ₁ = rho s C α δ₂) :
    col s (nd s δ₁ γ₁) ≠ col s (nd s δ₂ γ₂) := by
  intro h
  have hcode := Encodable.encode_injective h
  have hbelow : Below (nd s δ₁ γ₁) (nd s δ₂ γ₂) := by
    refine ⟨h12, node_ext rfl fun ξ hξ ↦ ?_⟩
    change ξ < γ₁ at hξ
    change ev (res (nd s δ₂ γ₂) γ₁) ξ = _
    rw [ev_res _ hξ, ev_nd s (hξ.trans h12), ev_nd s hξ]
    exact (hagree ξ hξ).symm
  exact code_ne s γ₂ _ rfl (nd_mem_T s h2) _ (nd_mem_T s h1) hbelow hcode

end TopologyByExample.SpecialWalk
