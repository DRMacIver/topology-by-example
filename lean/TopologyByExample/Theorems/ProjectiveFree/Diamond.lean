/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.ProjectiveFree.Rows
import TopologyByExample.Theorems.ProjectiveFree.Limit
import TopologyByExample.Theorems.ProjectiveFree.Recursion

/-!
# A free Souslin tree from the diamond principle

The nodes of level `α < ω₁` of the tree are the restrictions to `α` of countably many functions
`f α n` from `ω₁` to the integers. Every node extends to all higher levels, and every node has one
immediate successor for each integer. The branches which are continued at a limit level are chosen
generically for the set of pairs of nodes which is guessed there, so that a set of pairs of nodes
is reflected at some level. Whenever two functions which differ below this level extend a pair of
the set, they extend a pair of the set of smaller height. In particular the product of two disjoint
cones of the tree has no uncountable antichain. That the diamond principle gives such trees, which
are called free or full, is due to R. B. Jensen.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.

Codex (OpenAI's AI model), working under the direction of David R. MacIver,
extracted and reorganized this argument for the main library.
-/

public section

open Set Order

namespace TopologyByExample.OpenProblems.Resolved.FreeTree

/-- The set of countable ordinals. -/
local notation "Ω₁" => OrdinalCombinatorics.OmegaOne

private theorem exists_system (S : Ω₁ → Set (Node × Node)) :
    ∃ f : Ω₁ → Row, ∀ α, Stage (S α) f α (f α) := by
  refine LadderSystem.exists_rec (fun f α d => Stage (S α) f α d)
    (fun _ _ _ _ h H => H.congr h) fun f α ih => ?_
  by_cases h : ∃ β, β ⋖ α
  · obtain ⟨β, hβ⟩ := h
    exact exists_successor hβ (fun γ hγ n => (ih β hβ.lt).initial n γ hγ) (ih β hβ.lt).extend
  · push Not at h
    by_cases h1 : ∃ β, β < α
    · exact exists_limit _ h h1 (fun β hβ γ hγ n => (ih β hβ).initial n γ hγ)
        fun β hβ => (ih β hβ).extend
    · exact ⟨fun _ _ => 0, fun _ β hβ => (h1 ⟨β, hβ⟩).elim, fun β hβ => (h1 ⟨β, hβ⟩).elim,
        fun β hβ => (h β hβ).elim, fun _ h2 => (h1 h2).elim⟩

private theorem isClub_closed (φ : Ω₁ → Ω₁) : IsClub {δ : Ω₁ | ∀ t < δ, φ t < δ} := by
  have : IsRegularCardinalOrder Ω₁ := ⟨by
    rw [RudinDowker.cof_index 0, Cardinal.ord_aleph]
    exact (Ordinal.type_toType _).le⟩
  refine IsClub.diag ?_ fun t => isClub_Ioi (φ t)
  rw [RudinDowker.cof_index 0, Nat.cast_zero, zero_add]
  exact Cardinal.aleph0_lt_aleph_one.ne'

private theorem exists_code : ∃ e : Node × Node → Ω₁, Function.Injective e := by
  have h1 : Cardinal.aleph0 ≤ Cardinal.mk Ω₁ := by
    change _ ≤ Cardinal.mk (RudinDowker.Index 0)
    rw [RudinDowker.cardinal_index]
    exact Cardinal.aleph0_le_aleph _
  have h : Cardinal.mk (Node × Node) ≤ Cardinal.mk Ω₁ := by
    simp only [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.mk_nat, Cardinal.mul_aleph0_eq h1,
      Cardinal.mul_eq_self h1, le_refl]
  obtain ⟨e⟩ := h
  exact ⟨e, e.injective⟩

private theorem countable_nodes (t : Ω₁) : {u : Node | u.1 ≤ t}.Countable := by
  have h : (Iic t).Countable := by
    rw [← insert_Iio]
    exact (to_countable (Iio t)).insert t
  refine (h.prod (countable_univ (α := ℕ))).mono ?_
  exact fun u hu => ⟨hu, mem_univ _⟩

/-- Two extensions of a node by nodes on one branch have a common extension on the branch. -/
private theorem exists_upper {f : Ω₁ → Row} {u v : Node} {x : Ω₁ → ℤ} (hu : On f u x)
    (hv : On f v x) : ∃ w, Le f u w ∧ Le f v w := by
  rcases le_total u.1 v.1 with h | h
  · exact ⟨v, hu.le hv h, .refl v⟩
  · exact ⟨u, .refl u, hv.le hu h⟩

/-- The diamond principle gives a free tree. -/
theorem exists_free (h : OrdinalCombinatorics.Diamond) : ∃ f : Ω₁ → Row, Free f := by
  classical
  obtain ⟨g⟩ := h
  obtain ⟨e, he⟩ := exists_code
  obtain ⟨f, hf⟩ := exists_system fun α => {p | e p ∈ g.guess α ∧ p.1.1 < α ∧ p.2.1 < α}
  refine ⟨f, fun α n β hβ => (hf α).initial n β hβ, fun α β hβ m => (hf α).extend β hβ m,
    fun β m k => ?_, fun 𝒰 α₀ => ?_⟩
  · obtain ⟨α, hα, hmin⟩ := (wellFounded_lt (α := Ω₁)).has_min (Ioi β) (exists_gt β)
    have hc : β ⋖ α := ⟨hα, fun γ h1 h2 => hmin γ h1 h2⟩
    obtain ⟨n, hn⟩ := (hf α).split β hc m k
    exact ⟨α, n, hα, hn⟩
  -- the levels of least witnesses
  let W (u v : Node) : Ω₁ := if H : ∃ w : Node × Node, Le f u w.1 ∧ Le f v w.2 ∧
    ∃ p ∈ 𝒰, Le f p.1 w.1 ∧ Le f p.2 w.2 then max H.choose.1.1 H.choose.2.1 else α₀
  have hφ (t : Ω₁) : ∃ s, t < s ∧ (∀ u v : Node, u.1 ≤ t → v.1 ≤ t → e (u, v) < s) ∧
      ∀ u v : Node, u.1 ≤ t → v.1 ≤ t → W u v < s := by
    have hc := (countable_nodes t).prod (countable_nodes t)
    obtain ⟨s, hs⟩ := OrdinalCombinatorics.exists_bound_of_countable
      (((hc.image e).union (hc.image fun p => W p.1 p.2)).insert t)
    exact ⟨s, hs (mem_insert _ _),
      fun u v hu hv => hs (mem_insert_of_mem _ (.inl ⟨(u, v), ⟨hu, hv⟩, rfl⟩)),
      fun u v hu hv => hs (mem_insert_of_mem _ (.inr ⟨(u, v), ⟨hu, hv⟩, rfl⟩))⟩
  choose φ hφ1 hφ2 hφ3 using hφ
  obtain ⟨α, h1, h2, h3⟩ := g.stationary (e '' 𝒰) ((isClub_closed φ).inter
    (by rw [RudinDowker.cof_index 0]; simp) (isClub_Ioi α₀))
  change ∀ t < α, φ t < α at h2
  have hbig {u v : Node} (hu : u.1 < α) (hv : v.1 < α) :
      e (u, v) < α ∧ W u v < α := by
    have h4 := max_lt hu hv
    exact ⟨(hφ2 _ u v (le_max_left _ _) (le_max_right _ _)).trans (h2 _ h4),
      (hφ3 _ u v (le_max_left _ _) (le_max_right _ _)).trans (h2 _ h4)⟩
  have hS {p : Node × Node} (h4 : p.1.1 < α ∧ p.2.1 < α) : e p ∈ g.guess α ↔ p ∈ 𝒰 := by
    rw [h1]
    constructor
    · rintro ⟨⟨q, hq, hqp⟩, -⟩
      exact he hqp ▸ hq
    · exact fun hp => ⟨mem_image_of_mem e hp, (hbig h4.1 h4.2).1⟩
  have hlim : ∀ β, ¬ β ⋖ α := fun β hβ => hβ.2 (hφ1 β) (h2 β hβ.lt)
  refine ⟨α, h3, fun x y ⟨i, hi⟩ ⟨j, hj⟩ hxy p hp hpx hpy => ?_⟩
  have hij : i ≠ j := by
    rintro rfl
    exact hxy (hi.trans hj.symm)
  have hx {u : Node} (hu : u.1 < α) (h : On f u (f α i)) : On f u x := (hi.mono hu.le).trans h
  have hy {u : Node} (hu : u.1 < α) (h : On f u (f α j)) : On f u y := (hj.mono hu.le).trans h
  rcases (hf α).generic hlim ⟨α₀, h3⟩ i j hij with
    ⟨q, ⟨hq, -⟩, h4, h5, h6⟩ | ⟨u, v, h4, h5, h6⟩
  · exact ⟨q, (hS h4).mp hq, h4, hx h4.1 h5, hy h4.2 h6⟩
  · exfalso
    obtain ⟨w, hw1, hw2⟩ := exists_upper (hx h4.1 h5.1) hpx
    obtain ⟨z, hz1, hz2⟩ := exists_upper (hy h4.2 h5.2) hpy
    have H : ∃ w : Node × Node, Le f u w.1 ∧ Le f v w.2 ∧
      ∃ p ∈ 𝒰, Le f p.1 w.1 ∧ Le f p.2 w.2 := ⟨(w, z), hw1, hz1, p, hp, hw2, hz2⟩
    have h7 := (hbig h4.1 h4.2).2
    simp only [W, dite_eq_left H, max_lt_iff] at h7
    obtain ⟨h8, h9, q, hq, hq1, hq2⟩ := H.choose_spec
    have h10 : q.1.1 < α ∧ q.2.1 < α := ⟨hq1.1.trans_lt h7.1, hq2.1.trans_lt h7.2⟩
    exact h6 q ⟨(hS h10).mpr hq, h10⟩ _ _ h7.1 h7.2 h8 h9 hq1 hq2

end TopologyByExample.OpenProblems.Resolved.FreeTree
