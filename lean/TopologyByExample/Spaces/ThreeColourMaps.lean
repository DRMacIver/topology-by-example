/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThreeColourGraph

/-!
# Continuous self-maps of the three-colour graph

Cofinite convergence gives an eventual output type on each residue class.
The short and long edges force these types to be different, all vertices,
and in the original cyclic order. The index distances then force a shift.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ThreeColourGraph

open Space

private def ht : Space → ℕ
  | vertex k | edge k _ => k
  | limit => 0

private def lab : Space → ℕ
  | vertex k => k % 3
  | edge _ _ => 3
  | limit => 4

private def linked (x y : Space) := ∃ z, x ∈ down z ∧ y ∈ down z

private theorem limits {x : Space} (h : linked limit x) : x = limit := by
  obtain ⟨z, hz, hx⟩ := h
  cases z <;> simp_all [down]

private theorem bounds {x y : Space} (h : x ∈ down y) :
    ht y ≤ ht x ∧ ht x ≤ ht y + 4 := by
  cases y with
  | vertex k => simp [down] at h; simp [h]
  | limit => simp [down] at h; simp [h]
  | edge k b =>
    simp only [down, mem_insert_iff, mem_singleton_iff] at h
    rcases h with rfl|rfl|rfl <;> cases b <;> simp [ht, target]; omega

private theorem same_label {x y : Space} (h : linked x y) (e : lab x = lab y) : x = y := by
  obtain ⟨z, hx, hy⟩ := h
  cases z with
  | vertex k => simp_all [down]
  | limit => simp_all [down]
  | edge k b =>
    simp only [down, mem_insert_iff, mem_singleton_iff] at hx hy
    rcases hx with rfl|rfl|rfl <;> rcases hy with rfl|rfl|rfl <;>
      first | rfl | (cases b <;> simp [lab, target] at e <;> omega)

private theorem below_edge {x : Space} {k : ℕ} {b : Bool} (h : edge k b ∈ down x) :
    x = edge k b := by
  cases x <;> simp_all [down, eq_comm, and_comm]

private theorem edge_of_vertices {x : Space} {m n : ℕ} (hm : vertex m ∈ down x)
    (hn : vertex n ∈ down x) (he : m < n) : ∃ b, x = edge m b ∧ target m b = n := by
  cases x with
  | vertex k => simp [down] at hm hn; omega
  | limit => simp [down] at hm
  | edge k b =>
    simp only [down, mem_insert_iff, mem_singleton_iff, vertex.injEq, false_or,
      reduceCtorEq] at hm hn
    exact ⟨b, by simp only [edge.injEq, and_true]; unfold target at *; omega⟩

private theorem unique_edge {x y : Space} {a b : ℕ} (h : a ≠ b)
    (hxa : vertex a ∈ down x) (hxb : vertex b ∈ down x)
    (hya : vertex a ∈ down y) (hyb : vertex b ∈ down y) : x = y := by
  have aux {m n : ℕ} (h : m < n) {x y : Space}
      (hx : vertex m ∈ down x) (hx' : vertex n ∈ down x)
      (hy : vertex m ∈ down y) (hy' : vertex n ∈ down y) : x = y := by
    obtain ⟨u, rfl, hu⟩ := edge_of_vertices hx hx' h
    obtain ⟨v, rfl, hv⟩ := edge_of_vertices hy hy' h
    cases u <;> cases v <;> simp_all [target]
  rcases lt_or_gt_of_ne h with h|h
  · exact aux h hxa hxb hya hyb
  exact aux h hxb hxa hyb hya

variable (f : C(Space, Space))

private theorem incident (k : ℕ) (b : Bool) :
    f (vertex k) ∈ down (f (edge k b)) ∧
      f (vertex (target k b)) ∈ down (f (edge k b)) :=
  ⟨monotone f.continuous (by simp [down]), monotone f.continuous (by simp [down])⟩

private theorem short (k : ℕ) : linked (f (vertex k)) (f (vertex (k + 1))) := by
  exact ⟨_, incident f k false⟩

private theorem long (k : ℕ) : linked (f (vertex k)) (f (vertex (k + 4))) := by
  exact ⟨_, incident f k true⟩

private theorem bounded (M : ℕ) (h : ∀ k, ht (f (vertex k)) ≤ M) : (range f).Finite := by
  let T := Iic M
  let B := (vertex '' T) ∪ (fun p : ℕ × Bool ↦ edge p.1 p.2) '' (T ×ˢ univ)
  have hb : B.Finite := ((finite_Iic _).image _).union
    (((finite_Iic _).prod (finite_univ (α := Bool))).image _)
  have aux (x : Space) (hx : ht x ≤ M) : x ∈ insert limit B := by
    cases x with
    | vertex k => exact Or.inr (Or.inl (mem_image_of_mem _ hx))
    | edge k b => exact Or.inr (Or.inr ⟨(k, b), ⟨hx, trivial⟩, rfl⟩)
    | limit => exact Or.inl rfl
  apply ((hb.insert limit).insert (f limit)).subset
  apply range_subset_iff.mpr
  rintro (k|⟨k, b⟩|_)
  · exact Or.inr (aux _ (h k))
  · exact Or.inr (aux _ ((bounds (incident f k b).1).1.trans (h k)))
  exact Or.inl rfl

private theorem no_constant (hf : (range f).Infinite) (a : ℕ)
    (hc : ∀ k, a ≤ k → k % 3 = a % 3 → f (vertex k) = f (vertex (k + 3))) : False := by
  obtain ⟨M, hM⟩ := ((finite_Iic (a + 2)).image fun k ↦ ht (f (vertex k))).bddAbove
  apply hf
  apply bounded f (M + 8)
  have he (n : ℕ) : f (vertex (a + 3 * n)) = f (vertex a) := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [show a + 3 * (n + 1) = a + 3 * n + 3 by omega, ← hc (a + 3 * n) (by omega) (by omega), ih]
  have next (k : ℕ) : ht (f (vertex (k + 1))) ≤ ht (f (vertex k)) + 4 := by
    obtain ⟨z, hz, hz'⟩ := short f k
    have := bounds hz
    have := bounds hz'
    omega
  intro k
  by_cases hak : k < a
  · exact (hM (mem_image_of_mem _ (show k ∈ Iic (a + 2) by simp; omega))).trans (by omega)
  let m := a + 3 * ((k - a) / 3)
  have hm : ht (f (vertex m)) ≤ M := by
    rw [show f (vertex m) = f (vertex a) from he _]
    exact hM (mem_image_of_mem _ (by simp))
  have e : k = m ∨ k = m + 1 ∨ k = m + 1+1 := by unfold m; omega
  have := next m
  have := next (m + 1)
  rcases e with e|e|e <;> rw [e] <;> omega

private theorem not_limit (hf : (range f).Infinite) (a : ℕ) : f (vertex a) ≠ limit := by
  intro h
  have aux (k : ℕ) (hk : a ≤ k) : f (vertex k) = limit := by
    induction k, hk using Nat.le_induction with
    | base => exact h
    | succ k _ ih => exact limits (ih ▸ short f k)
  exact no_constant f hf a fun k h _ ↦ (aux k h).trans (aux (k + 3) (by omega)).symm

private theorem eventual_colour :
    ∃ N, ∀ k ≥ N, ∀ i : Fin 3, f (vertex k) ∈ colour i →
      f limit ∈ colour i ∧ ∀ m, m % 3 = k % 3 → f (vertex m) ∈ colour i := by
  classical
  have aux (i : Fin 3) : ∀ᶠ k : ℕ in atTop, f (vertex k) ∈ colour i →
      f limit ∈ colour i ∧ ∀ m, m % 3 = k % 3 → f (vertex m) ∈ colour i := by
    by_cases h : f ⁻¹' colour i = univ
    · have H (x : Space) : f x ∈ colour i := by rw [← mem_preimage, h]; trivial
      exact Eventually.of_forall fun _ _ ↦ ⟨H _, fun _ _ ↦ H _⟩
    obtain ⟨I, S, he⟩ := closed_form ((closed_colour i).preimage f.continuous) h
    filter_upwards [eventually_gt_atTop (S.sup ht)] with k hk hki
    have hm : vertex k ∈ f ⁻¹' colour i := hki
    rw [he] at hm
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hm.resolve_left fun h ↦
      hk.not_ge (Finset.le_sup (f := ht) h))
    refine ⟨?_, fun m hmk ↦ ?_⟩
    · change limit ∈ f ⁻¹' colour i
      rw [he]
      exact Or.inr (mem_iUnion.mpr ⟨j, Or.inl rfl⟩)
    change vertex m ∈ f ⁻¹' colour i
    rw [he]
    exact Or.inr (mem_iUnion.mpr ⟨j, vertex_mem_colour.mpr
      (hmk.trans (vertex_mem_colour.mp hj))⟩)
  exact eventually_atTop.mp (eventually_all.mpr aux)

private theorem transfer {p q : Space} (hp : p ≠ limit) (hq : q ≠ limit)
    (h : ∀ i, p ∈ colour i ↔ q ∈ colour i) : lab p = lab q := by
  have eq (x : Space) (hx : x ≠ limit) (i : Fin 3) : x ∈ colour i ↔ lab x = i.val := by
    cases x with
    | vertex k => exact vertex_mem_colour
    | edge k b => simp [colour, lab]; omega
    | limit => contradiction
  have lo (x : Space) (hx : x ≠ limit) : lab x ≤ 3 := by
    cases x <;> simp_all [lab]; omega
  have h₁ := (eq p hp 0).symm.trans ((h 0).trans (eq q hq 0))
  have h₂ := (eq p hp 1).symm.trans ((h 1).trans (eq q hq 1))
  have h₃ := (eq p hp 2).symm.trans ((h 2).trans (eq q hq 2))
  simp only [Fin.val_zero, Fin.val_one] at h₁ h₂ h₃
  have := lo p hp
  have := lo q hq
  omega

private theorem inside {a b : Space} (h : linked a b) (he : lab a = 3) : b ∈ down a := by
  obtain ⟨z, ha, hb⟩ := h
  cases a with
  | vertex k => simp [lab] at he; omega
  | limit => contradiction
  | edge k c => exact below_edge ha ▸ hb

private theorem is_vertex {x : Space} (hx : x ≠ limit) (he : lab x ≠ 3) :
    ∃ k, x = vertex k := by
  cases x with
  | vertex k => exact ⟨k, rfl⟩
  | edge k b => contradiction
  | limit => contradiction

private theorem permutation (hf : (range f).Infinite) :
    (∀ k, f (vertex k) = vertex (ht (f (vertex k)))) ∧
    (∀ k m, lab (f (vertex k)) = lab (f (vertex m)) ↔ k % 3 = m % 3) ∧ f limit = limit := by
  obtain ⟨N, hN⟩ := eventual_colour f
  let a (k) := f (vertex k)
  let l (k) := lab (a k)
  have per (k m) (hk : N ≤ k) (hm : N ≤ m) (he : k % 3 = m % 3) : l k = l m :=
    transfer (not_limit f hf k) (not_limit f hf m) fun i ↦
      ⟨fun h ↦ (hN k hk i h).2 m he.symm, fun h ↦ (hN m hm i h).2 k he⟩
  have adj (k) (hk : N ≤ k) : l k ≠ l (k + 1) := by
    intro e
    apply no_constant f hf k
    intro j hj hjk
    exact (same_label (long f j) ((per j k (by omega) hk hjk).trans
      (e.trans (per (k + 1) (j + 4) (by omega) (by omega) (by omega))))).trans
      (same_label (short f (j + 3)) ((per (j + 3) k (by omega) hk (by omega)).trans
        (e.trans (per (k + 1) (j + 4) (by omega) (by omega) (by omega))))).symm
  have inj (k m) (hk : N ≤ k) (hm : N ≤ m) (he : l k = l m) : k % 3 = m % 3 := by
    by_contra hn
    have e : (k + 1) % 3 = m % 3 ∨ (m + 1) % 3 = k % 3 := by omega
    rcases e with e | e
    · exact adj k hk (he.trans (per m (k + 1) hm (by omega) e.symm))
    exact adj m hm (he.symm.trans (per k (m + 1) hk (by omega) e.symm))
  have vert (k) (hk : N < k) : ∃ t, a k = vertex t := by
    apply is_vertex (not_limit f hf k)
    intro e
    apply no_constant f hf k
    intro j hj hjk
    have h₁ : l j = 3 := (per j k (by omega) hk.le hjk).trans e
    have h₂ : l (j + 3) = 3 := (per (j + 3) k (by omega) hk.le (by omega)).trans e
    obtain ⟨p, hp⟩ := is_vertex (not_limit f hf (j - 1))
      (fun h ↦ adj (j - 1) (by omega) (h.trans (by rw [Nat.sub_add_cancel (by omega), h₁])))
    obtain ⟨q, hq⟩ := is_vertex (not_limit f hf (j + 4))
      (fun h ↦ adj (j + 3) (by omega) (h₂.trans h.symm))
    have hpq : p ≠ q := by
      rintro rfl
      have hh := inj (j - 1) (j + 4) (by omega) (by omega) (by unfold l a; rw [hp, hq])
      omega
    apply unique_edge hpq
    · rw [← hp]
      obtain ⟨z, hz, hz'⟩ := short f (j - 1)
      rw [Nat.sub_add_cancel (by omega)] at hz'
      exact inside ⟨z, hz', hz⟩ h₁
    · rw [← hq]
      exact inside (long f j) h₁
    · rw [← hp]
      obtain ⟨z, hz, hz'⟩ := long f (j - 1)
      rw [show j - 1+4 = j + 3 by omega] at hz'
      exact inside ⟨z, hz', hz⟩ h₂
    · rw [← hq]
      exact inside (short f (j + 3)) h₂
  let r (k : ℕ) := k + 3 * (N+1)
  have large (k) : N < r k := by unfold r; omega
  have congr (k) : k % 3 = r k % 3 := by unfold r; omega
  have same (k) : l (r k) = l k ∧ l k < 3 ∧ f limit ∈ colour ⟨l k % 3, by omega⟩ := by
    obtain ⟨p, hp⟩ := vert (r k) (large k)
    have hl : l (r k) = p % 3 := by unfold l; rw [hp]; rfl
    let i : Fin 3 := ⟨p % 3, by omega⟩
    have hh : a (r k) ∈ colour i := by rw [hp]; exact vertex_mem_colour.mpr rfl
    obtain ⟨h₁, h₂⟩ := hN _ (large k).le _ hh
    have hx : l k = p % 3 := by
      have h := h₂ k (congr k)
      have hn := not_limit f hf k
      unfold l a
      cases e : f (vertex k) with
      | limit => contradiction
      | vertex m => rw [e] at h; exact vertex_mem_colour.mp h
      | edge m b => simp [e, colour] at h
    refine ⟨hl.trans hx.symm, by omega, ?_⟩
    have hei : (⟨l k % 3, by omega⟩ : Fin 3) = i := Fin.ext (by simp [i, hx])
    rwa [hei]
  have lab_inj (k m) : l k = l m ↔ k % 3 = m % 3 := by
    rw [← (same k).1, ← (same m).1]
    exact ⟨fun h ↦ (congr k).trans ((inj _ _ (large k).le (large m).le h).trans (congr m).symm),
      fun h ↦ per _ _ (large k).le (large m).le ((congr k).symm.trans (h.trans (congr m)))⟩
  refine ⟨fun k ↦ ?_, lab_inj, ?_⟩
  · obtain ⟨p, hp⟩ := is_vertex (not_limit f hf k) (same k).2.1.ne
    rw [hp]
    rfl
  have hx := (same 0).2.2
  have hy := (same 1).2.2
  cases e : f limit with
  | limit => rfl
  | edge m b => simp [e, colour] at hx
  | vertex m =>
    rw [e, vertex_mem_colour] at hx hy
    have h : l 0 ≠ l 1 := mt (lab_inj _ _).mp (by decide)
    have := (same 0).2.1
    have := (same 1).2.1
    dsimp at hx hy
    omega

private theorem step_size {m n : ℕ} (h : linked (vertex m) (vertex n)) (hne : m ≠ n) :
    m + 1 = n ∨ m + 4 = n ∨ n + 1 = m ∨ n + 4 = m := by
  obtain ⟨x, hx, hy⟩ := h
  rcases lt_or_gt_of_ne hne with h|h
  · obtain ⟨b, _, hb⟩ := edge_of_vertices hx hy h
    cases b <;> simp [target] at hb <;> omega
  obtain ⟨b, _, hb⟩ := edge_of_vertices hy hx h
  cases b <;> simp [target] at hb <;> omega

private theorem index_shift (g : ℕ → ℕ)
    (h₁ : ∀ k, g k + 1 = g (k + 1) ∨ g k + 4 = g (k + 1) ∨
      g (k + 1) + 1 = g k ∨ g (k + 1) + 4 = g k)
    (h₂ : ∀ k, g k % 3 ≠ g (k + 2) % 3) (h₄ : ∀ k, g (k + 4) ≤ g k + 4) :
    ∀ k, g k = g 0 + k := by
  have inc (k : ℕ) : g k < g (k + 1) := by
    by_contra! hn
    have dec (j : ℕ) (hj : k ≤ j) : g (j + 1) < g j := by
      induction j, hj using Nat.le_induction with
      | base => have := h₁ k; omega
      | succ j _ ih =>
        have := h₁ j
        have := h₁ (j + 1)
        have : g j % 3 ≠ g (j + 1+1) % 3 := h₂ j
        omega
    have bound (j : ℕ) (hj : k ≤ j) : g j + j ≤ g k + k := by
      induction j, hj using Nat.le_induction with
      | base => exact le_rfl
      | succ j hj ih => have := dec j hj; omega
    have := bound (g k + k + 1) (by omega)
    omega
  intro k
  induction k with
  | zero => simp
  | succ k ih =>
    have := inc k
    have : g (k + 1) < g (k + 2) := inc (k + 1)
    have : g (k + 2) < g (k + 3) := inc (k + 2)
    have : g (k + 3) < g (k + 4) := inc (k + 3)
    have := h₄ k
    omega

/-- An infinite-image self-map shifts the graph by a fixed nonnegative
integer and fixes the additional point. -/
theorem infinite_image (hf : (range f).Infinite) :
    ∃ d : ℕ, (∀ k, f (vertex k) = vertex (d + k)) ∧
      (∀ k b, f (edge k b) = edge (d + k) b) ∧ f limit = limit := by
  obtain ⟨hv, hl, hw⟩ := permutation f hf
  let g (k) := ht (f (vertex k))
  have he (k) : f (vertex k) = vertex (g k) := hv k
  have diff (k m) (h : k % 3 ≠ m % 3) : g k % 3 ≠ g m % 3 := by
    have hh := mt (hl k m).mp h
    rw [he k, he m] at hh
    exact hh
  have shift := index_shift g (fun k ↦ by
    have h := short f k
    rw [he k, he (k + 1)] at h
    exact step_size h (fun e ↦ diff k (k + 1) (by omega) (by rw [e])))
    (fun k ↦ diff k (k + 2) (by omega)) (fun k ↦ by
      obtain ⟨z, hz, hz'⟩ := long f k
      exact (bounds hz').2.trans (Nat.add_le_add_right (bounds hz).1 _))
  have v (k) : f (vertex k) = vertex (g 0 + k) := by rw [he k, shift k]
  refine ⟨g 0, v, fun k b ↦ ?_, hw⟩
  obtain ⟨ha, hb⟩ := incident f k b
  rw [v] at ha hb
  refine unique_edge (by unfold target; omega) ha hb (by simp [down]) ?_
  have e : g 0 + target k b = target (g 0 + k) b := by unfold target; omega
  rw [e]
  simp [down]

private abbrev Code := ℕ ⊕ (Σ S : Finset Space, S → Opens Space)

private def Fits : Code → Prop
  | .inl d => (∀ k, f (vertex k) = vertex (d + k)) ∧
      (∀ k b, f (edge k b) = edge (d + k) b) ∧ f limit = limit
  | .inr ⟨S, U⟩ => (∀ x, f x ∈ S) ∧
      ∀ s : S, (U s).carrier = (f ⁻¹' down s.val)ᶜ

private theorem code : ∃ c, Fits f c := by
  classical
  by_cases h : (range f).Finite
  · let U (s : h.toFinset) : Opens Space :=
      ⟨_, ((closed s.val).preimage f.continuous).isOpen_compl⟩
    exact ⟨.inr ⟨h.toFinset, U⟩, fun x ↦ h.mem_toFinset.mpr (mem_range_self _), fun _ ↦ rfl⟩
  obtain ⟨d, hd⟩ := infinite_image f h
  exact ⟨.inl d, hd⟩

private theorem unique (g : C(Space, Space)) (c : Code) (hf : Fits f c)
    (hg : Fits g c) : f = g := by
  ext x
  rcases c with d|⟨S, U⟩
  · cases x with
    | vertex k => exact (hf.1 k).trans (hg.1 k).symm
    | edge k b => exact (hf.2.1 k b).trans (hg.2.1 k b).symm
    | limit => exact hf.2.2.trans hg.2.2.symm
  have h (s : S) : f x ∈ down s.val ↔ g x ∈ down s.val :=
    Set.ext_iff.mp (compl_injective ((hf.2 s).symm.trans (hg.2 s))) x
  have ha : g x ∈ down (f x) := (h ⟨f x, hf.1 x⟩).mp (spec.mp (specializes_refl _))
  have hb : f x ∈ down (g x) := (h ⟨g x, hg.1 x⟩).mpr (spec.mp (specializes_refl _))
  cases e : f x <;> cases e' : g x <;> simp_all [down]

/-- The graph has only countably many continuous self-maps. -/
theorem countableMaps : CountableEndomorphisms Space := by
  choose c hc using code
  refine ⟨Function.Injective.countable (f := c) fun f g he ↦ unique f g (c f) (hc f) ?_⟩
  rw [he]
  exact hc g

end TopologyByExample.ThreeColourGraph
