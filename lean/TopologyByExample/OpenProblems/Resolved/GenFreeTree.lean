/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.Diamond
import TopologyByExample.OpenProblems.Resolved.LadderSystem

/-!
# A free Souslin tree from the diamond principle

The nodes of level `α < ω₁` of the tree are the restrictions to `α` of countably many functions
`f α n` from `ω₁` to the integers. Every node extends to all higher levels, and every node has one
immediate successor for each integer. The branches which are continued at a limit level are chosen
generically for the set of pairs of nodes which is guessed there, so that a set of pairs of nodes
is reflected at some level: whenever two functions which differ below this level extend a pair of
the set, they extend a pair of the set of smaller height. In particular the product of two disjoint
cones of the tree has no uncountable antichain. That the diamond principle gives such trees, which
are called free or full, is due to R. B. Jensen.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Order

namespace TopologyByExample.OpenProblems.Resolved.FreeTree

/-- The set of countable ordinals. -/
local notation "Ω₁" => OrdinalCombinatorics.OmegaOne

/-- The rows of a level. -/
abbrev Row : Type := ℕ → Ω₁ → ℤ

/-- A node is given by its level and its number. -/
abbrev Node : Type := Ω₁ × ℕ

/-- Two functions agree below `β`. -/
@[expose] def Agree (β : Ω₁) (x y : Ω₁ → ℤ) : Prop := ∀ γ < β, x γ = y γ

theorem Agree.symm {β : Ω₁} {x y : Ω₁ → ℤ} (h : Agree β x y) : Agree β y x :=
  fun γ hγ => (h γ hγ).symm

theorem Agree.trans {β : Ω₁} {x y z : Ω₁ → ℤ} (h : Agree β x y) (h' : Agree β y z) :
    Agree β x z := fun γ hγ => (h γ hγ).trans (h' γ hγ)

theorem Agree.mono {β γ : Ω₁} {x y : Ω₁ → ℤ} (h : Agree β x y) (hγ : γ ≤ β) : Agree γ x y :=
  fun δ hδ => h δ (hδ.trans_le hγ)

/-- The function `x` extends the node `u`. -/
@[expose] def On (f : Ω₁ → Row) (u : Node) (x : Ω₁ → ℤ) : Prop := Agree u.1 x (f u.1 u.2)

/-- The node `v` extends the node `u`. -/
@[expose] def Le (f : Ω₁ → Row) (u v : Node) : Prop := u.1 ≤ v.1 ∧ On f u (f v.1 v.2)

theorem Le.refl {f : Ω₁ → Row} (u : Node) : Le f u u := ⟨le_rfl, fun _ _ => rfl⟩

theorem Le.on {f : Ω₁ → Row} {u v : Node} (h : Le f u v) {x : Ω₁ → ℤ} (hx : On f v x) :
    On f u x := (hx.mono h.1).trans h.2

theorem Le.trans {f : Ω₁ → Row} {u v w : Node} (h : Le f u v) (h' : Le f v w) : Le f u w :=
  ⟨h.1.trans h'.1, h.on h'.2⟩

theorem On.le {f : Ω₁ → Row} {u v : Node} {x : Ω₁ → ℤ} (hu : On f u x) (hv : On f v x)
    (h : u.1 ≤ v.1) : Le f u v := ⟨h, (hv.mono h).symm.trans hu⟩

/-- The conditions on the rows `d` of level `α`, given the earlier levels and a set of pairs. -/
private structure Stage (S : Set (Node × Node)) (f : Ω₁ → Row) (α : Ω₁) (d : Row) : Prop where
  initial : ∀ n, ∀ β < α, ∃ m, Agree β (d n) (f β m)
  extend : ∀ β < α, ∀ m, ∃ n, Agree β (d n) (f β m)
  split : ∀ β, β ⋖ α → ∀ m k, ∃ n, Agree β (d n) (f β m) ∧ d n β = k
  generic : (∀ β, ¬ β ⋖ α) → (∃ β, β < α) → ∀ i j, i ≠ j →
    (∃ p ∈ S, (p.1.1 < α ∧ p.2.1 < α) ∧ On f p.1 (d i) ∧ On f p.2 (d j)) ∨
    ∃ u v : Node, (u.1 < α ∧ v.1 < α) ∧ (On f u (d i) ∧ On f v (d j)) ∧
      ∀ p ∈ S, ∀ u' v' : Node, u'.1 < α → v'.1 < α → Le f u u' → Le f v v' →
        Le f p.1 u' → ¬ Le f p.2 v'

private theorem On.congr {f f' : Ω₁ → Row} {u : Node} {x : Ω₁ → ℤ} (h : On f u x)
    (hf : f u.1 = f' u.1) : On f' u x := by
  rw [On, ← hf]
  exact h

private theorem Le.congr {f f' : Ω₁ → Row} {u v : Node} (h : Le f u v) (hu : f u.1 = f' u.1)
    (hv : f v.1 = f' v.1) : Le f' u v := by
  refine ⟨h.1, ?_⟩
  rw [← hv]
  exact h.2.congr hu

private theorem Stage.congr {S : Set (Node × Node)} {f f' : Ω₁ → Row} {α : Ω₁} {d : Row}
    (hf : ∀ β < α, f β = f' β) (h : Stage S f α d) : Stage S f' α d where
  initial n β hβ := hf β hβ ▸ h.initial n β hβ
  extend β hβ m := hf β hβ ▸ h.extend β hβ m
  split β hβ m k := hf β hβ.lt ▸ h.split β hβ m k
  generic h1 h2 i j hij := by
    rcases h.generic h1 h2 i j hij with ⟨p, hp, h3, h4, h5⟩ | ⟨u, v, h3, h4, h5⟩
    · exact .inl ⟨p, hp, h3, h4.congr (hf _ h3.1), h5.congr (hf _ h3.2)⟩
    · refine .inr ⟨u, v, h3, ⟨h4.1.congr (hf _ h3.1), h4.2.congr (hf _ h3.2)⟩,
        fun p hp u' v' hu' hv' h6 h7 h8 h9 => ?_⟩
      exact h5 p hp u' v' hu' hv' (h6.congr (hf _ h3.1).symm (hf _ hu').symm)
        (h7.congr (hf _ h3.2).symm (hf _ hv').symm)
        (h8.congr (hf _ (h8.1.trans_lt hu')).symm (hf _ hu').symm)
        (h9.congr (hf _ (h9.1.trans_lt hv')).symm (hf _ hv').symm)

private theorem exists_successor {f : Ω₁ → Row} {S : Set (Node × Node)} {α β : Ω₁} (h : β ⋖ α)
    (hi : ∀ γ < β, ∀ n, ∃ m, Agree γ (f β n) (f γ m))
    (he : ∀ γ < β, ∀ m, ∃ n, Agree γ (f β n) (f γ m)) : ∃ d, Stage S f α d := by
  classical
  obtain ⟨e⟩ : Nonempty (ℕ ≃ ℕ × ℤ) := inferInstance
  let d : Row := fun n γ => if γ = β then (e n).2 else f β (e n).1 γ
  have hle {γ : Ω₁} (hγ : γ < α) : γ ≤ β := not_lt.mp fun h' => h.2 h' hγ
  have hd (n : ℕ) : Agree β (d n) (f β (e n).1) := fun γ hγ => ite_eq_right hγ.ne
  refine ⟨d, fun n γ hγ => ?_, fun γ hγ m => ?_, fun γ hγ m k => ?_, fun h' => (h' β h).elim⟩
  · rcases (hle hγ).eq_or_lt with rfl | hγ
    · exact ⟨_, hd n⟩
    · obtain ⟨m, hm⟩ := hi γ hγ (e n).1
      exact ⟨m, ((hd n).mono hγ.le).trans hm⟩
  · rcases (hle hγ).eq_or_lt with rfl | hγ
    · refine ⟨e.symm (m, 0), ?_⟩
      have := hd (e.symm (m, 0))
      rwa [e.apply_symm_apply] at this
    · obtain ⟨n, hn⟩ := he γ hγ m
      refine ⟨e.symm (n, 0), ?_⟩
      have := hd (e.symm (n, 0))
      rw [e.apply_symm_apply] at this
      exact (this.mono hγ.le).trans hn
  · obtain rfl : γ = β := (hle hγ.lt).eq_of_not_lt fun h' => hγ.2 h' h.lt
    refine ⟨e.symm (m, k), ?_, ?_⟩
    · have := hd (e.symm (m, k))
      rwa [e.apply_symm_apply] at this
    · simp only [d, ite_true, e.apply_symm_apply]

private theorem exists_limit {f : Ω₁ → Row} (S : Set (Node × Node)) {α : Ω₁}
    (h0 : ∀ β, ¬ β ⋖ α) (h1 : ∃ β, β < α)
    (hi : ∀ β < α, ∀ γ < β, ∀ n, ∃ m, Agree γ (f β n) (f γ m))
    (he : ∀ β < α, ∀ γ < β, ∀ m, ∃ n, Agree γ (f β n) (f γ m)) : ∃ d, Stage S f α d := by
  classical
  let Nd : Type := {u : Node // u.1 < α}
  have hcα : Countable (Iio α) := inferInstance
  have hc : Countable Nd := by
    refine Function.Injective.countable (f := fun u : Nd =>
      ((⟨u.val.1, u.property⟩, u.val.2) : Iio α × ℕ)) fun u v h => Subtype.ext ?_
    exact Prod.ext (congrArg (fun p => p.1.val) h) (congrArg (fun p => p.2) h)
  obtain ⟨β₀, hβ₀⟩ := h1
  have : Nonempty Nd := ⟨⟨(β₀, 0), hβ₀⟩⟩
  have : Nonempty (Iio α) := ⟨⟨β₀, hβ₀⟩⟩
  obtain ⟨t, ht⟩ := exists_surjective_nat Nd
  obtain ⟨τ, hτ⟩ := exists_surjective_nat (Iio α ⊕ ℕ × ℕ)
  let Met : Iio α ⊕ ℕ × ℕ → (ℕ → Nd) → Prop
    | .inl β, q => ∀ i, β.val ≤ (q i).val.1
    | .inr (i, j), q => i ≠ j → (∃ p ∈ S, Le f p.1 (q i).val ∧ Le f p.2 (q j).val) ∨
        ∀ p ∈ S, ∀ u' v' : Node, u'.1 < α → v'.1 < α → Le f (q i).val u' → Le f (q j).val v' →
          Le f p.1 u' → ¬ Le f p.2 v'
  have hstep (a : Iio α ⊕ ℕ × ℕ) (p : ℕ → Nd) :
      ∃ q : ℕ → Nd, (∀ i, Le f (p i).val (q i).val) ∧ Met a q := by
    rcases a with β | ⟨i, j⟩
    · have h2 (u : Nd) : ∃ v : Nd, Le f u.val v.val ∧ β.val ≤ v.val.1 := by
        rcases le_or_gt β.val u.val.1 with h | h
        · exact ⟨u, .refl _, h⟩
        · obtain ⟨n, hn⟩ := he β.val β.property _ h u.val.2
          exact ⟨⟨(β.val, n), β.property⟩, ⟨h.le, hn⟩, le_rfl⟩
      choose g hg hg' using h2
      exact ⟨fun i => g (p i), fun i => hg _, fun i => hg' _⟩
    · by_cases h2 : ∃ r ∈ S, ∃ u' v' : Nd, Le f (p i).val u'.val ∧ Le f (p j).val v'.val ∧
          Le f r.1 u'.val ∧ Le f r.2 v'.val
      · obtain ⟨r, hr, u', v', h3, h4, h5, h6⟩ := h2
        refine ⟨Function.update (Function.update p i u') j v', fun k => ?_, fun hij =>
          .inl ⟨r, hr, ?_, ?_⟩⟩
        · by_cases hkj : k = j
          · subst hkj
            rwa [Function.update_self]
          · rw [Function.update_of_ne hkj]
            by_cases hki : k = i
            · subst hki
              rwa [Function.update_self]
            · rw [Function.update_of_ne hki]
              exact .refl _
        · rwa [Function.update_of_ne hij, Function.update_self]
        · rwa [Function.update_self]
      · refine ⟨p, fun k => .refl _, fun _ => .inr fun r hr u' v' hu' hv' h3 h4 h5 h6 => h2 ?_⟩
        exact ⟨r, hr, ⟨u', hu'⟩, ⟨v', hv'⟩, h3, h4, h5, h6⟩
  choose next hnext hmet using hstep
  let P : ℕ → ℕ → Nd := Nat.rec t fun n p => next (τ n) p
  have hP (n : ℕ) (i : ℕ) : Le f (P n i).val (P (n + 1) i).val := hnext (τ n) (P n) i
  have hmono (i : ℕ) {m n : ℕ} (hmn : m ≤ n) : Le f (P m i).val (P n i).val := by
    induction n, hmn using Nat.le_induction with
    | base => exact .refl _
    | succ n _ ih => exact ih.trans (hP n i)
  have hlevel (i : ℕ) (γ : Ω₁) : ∃ n, γ < α → γ < (P n i).val.1 := by
    by_cases hγ : γ < α
    · obtain ⟨β, hγβ, hβ⟩ : ∃ β, γ < β ∧ β < α := by
        by_contra! h
        exact h0 γ ⟨hγ, fun β h2 h3 => (h β h2).not_gt h3⟩
      obtain ⟨n, hn⟩ := hτ (.inl ⟨β, hβ⟩)
      have h2 := hmet (τ n) (P n)
      rw [hn] at h2
      refine ⟨n + 1, fun _ => hγβ.trans_le ?_⟩
      change β ≤ (next (τ n) (P n) i).val.1
      rw [hn]
      exact h2 i
    · exact ⟨0, fun h => absurd h hγ⟩
  choose N hN using hlevel
  let d : Row := fun i γ => f (P (N i γ) i).val.1 (P (N i γ) i).val.2 γ
  have hd (n i : ℕ) : On f (P n i).val (d i) := by
    intro γ hγ
    have h2 := hN i γ (hγ.trans (P n i).property)
    rcases le_total n (N i γ) with h | h
    · exact (hmono i h).2 γ hγ
    · exact ((hmono i h).2 γ h2).symm
  refine ⟨d, fun i β hβ => ?_, fun β hβ m => ?_, fun β hβ => (h0 β hβ).elim, fun _ _ i j hij => ?_⟩
  · have h2 := hN i β hβ
    obtain ⟨m, hm⟩ := hi _ (P (N i β) i).property β h2 (P (N i β) i).val.2
    exact ⟨m, ((hd (N i β) i).mono h2.le).trans hm⟩
  · obtain ⟨i, hi⟩ := ht ⟨(β, m), hβ⟩
    refine ⟨i, ?_⟩
    have h2 := hd 0 i
    change On f (t i).val (d i) at h2
    rw [hi] at h2
    exact h2
  · obtain ⟨n, hn⟩ := hτ (.inr (i, j))
    have h2 := hmet (τ n) (P n)
    rw [hn] at h2
    have h3 : next (.inr (i, j)) (P n) = P (n + 1) := by
      change _ = next (τ n) (P n)
      rw [hn]
    rw [h3] at h2
    rcases h2 hij with ⟨p, hp, h4, h5⟩ | h4
    · exact .inl ⟨p, hp, ⟨h4.1.trans_lt (P (n + 1) i).property,
        h5.1.trans_lt (P (n + 1) j).property⟩,
        h4.on (hd (n + 1) i), h5.on (hd (n + 1) j)⟩
    · exact .inr ⟨(P (n + 1) i).val, (P (n + 1) j).val, ⟨(P (n + 1) i).property,
        (P (n + 1) j).property⟩,
        ⟨hd (n + 1) i, hd (n + 1) j⟩, h4⟩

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

/-- The function `x` extends a node of level `α`. -/
@[expose] def InTree (f : Ω₁ → Row) (α : Ω₁) (x : Ω₁ → ℤ) : Prop := ∃ m, On f (α, m) x

/-- A normal tree of functions with integer splitting in which sets of pairs are reflected. -/
structure Free (f : Ω₁ → Row) : Prop where
  /-- Restrictions of nodes are nodes. -/
  initial : ∀ α n, ∀ β < α, InTree f β (f α n)
  /-- Every node extends to all higher levels. -/
  extend : ∀ α, ∀ β < α, ∀ m, ∃ n, On f (β, m) (f α n)
  /-- Every node has a successor for each integer. -/
  split : ∀ β m k, ∃ α n, β < α ∧ On f (β, m) (f α n) ∧ f α n β = k
  /-- A set of pairs of nodes is reflected at arbitrarily high levels. -/
  reflect : ∀ (𝒰 : Set (Node × Node)) (α₀ : Ω₁), ∃ α > α₀, ∀ x y, InTree f α x → InTree f α y →
    ¬ Agree α x y → ∀ p ∈ 𝒰, On f p.1 x → On f p.2 y →
      ∃ q ∈ 𝒰, (q.1.1 < α ∧ q.2.1 < α) ∧ On f q.1 x ∧ On f q.2 y

private theorem isClub_closed (φ : Ω₁ → Ω₁) : IsClub {δ : Ω₁ | ∀ t < δ, φ t < δ} := by
  refine IsClub.diag ?_ fun t => isClub_Ioi (φ t)
  rw [RudinDowker.cof_index 0]
  simp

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
