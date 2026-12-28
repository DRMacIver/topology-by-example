/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GraphInvolutions.Contractions

/-!
# Realizing an elementary graph split

To lift a projection past a contraction, partition the double vertex's inverse image into
two connected nonempty sets with the prescribed external adjacencies.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.GraphInvolutions

namespace Graph

variable {G H K : Graph}

/-- Some edge joins the two sets of vertices. -/
def Touch (G : Graph) (s t : Set G.V) : Prop := ∃ x ∈ s, ∃ y ∈ t, G.edge x y

/-- Two nonempty parts partitioning a connected vertex set are adjacent. -/
theorem Linked.touch {s a b : Set G.V} (hs : G.Linked s) (ha : a.Nonempty) (hb : b.Nonempty)
    (hd : Disjoint a b) (hu : a ∪ b = s) : G.Touch a b := by
  subst s
  obtain ⟨i, hi⟩ := ha
  obtain ⟨j, hj⟩ := hb
  obtain ⟨x, ⟨_, hx⟩, y, ⟨hy, hy'⟩, he⟩ := hs.cross a
    ⟨i, Or.inl hi, hi⟩ ⟨j, Or.inr hj, fun h ↦ disjoint_left.mp hd h hj⟩
  exact ⟨x, hx, y, hy.resolve_left hy', he⟩

/-- A connected projection from a partition into connected blocks with given adjacencies. -/
theorem Proj.of_blocks (w : G.V → Set K.V)
    (hc : ∀ i, ∃ x, i ∈ w x) (hu : ∀ {i x y}, i ∈ w x → i ∈ w y → x = y)
    (hl : ∀ x, K.Linked (w x)) (he : ∀ x y, G.edge x y ↔ K.Touch (w x) (w y)) :
    ∃ f : K.Proj G, ∀ i x, f i = x ↔ i ∈ w x := by
  choose f hf using hc
  have hw (i : K.V) (x : G.V) : f i = x ↔ i ∈ w x :=
    ⟨fun h ↦ h ▸ hf i, fun h ↦ hu (hf i) h⟩
  refine ⟨⟨f, ?_, ?_, ?_⟩, hw⟩
  · intro i j hij
    exact (he _ _).mpr ⟨i, hf i, j, hf j, hij⟩
  · intro x y hxy
    obtain ⟨i, hi, j, hj, hij⟩ := (he _ _).mp hxy
    exact ⟨i, j, (hw _ _).mpr hi, (hw _ _).mpr hj, hij⟩
  · intro x
    have h : {i | f i = x} = w x := Set.ext (fun i ↦ hw i x)
    rw [h]
    exact hl x

private theorem flip_touch {s t : Set G.V} : G.Touch s t ↔ G.Touch t s := by
  constructor <;> rintro ⟨x, hx, y, hy, he⟩ <;> exact ⟨y, hy, x, hx, G.flip he⟩

/-- A partition of one fibre into two nonempty connected regions, with the right
external adjacencies, realizes an elementary split of the base graph. -/
theorem Proj.Contracts.split {q : G.Proj H} {a b : G.V} (hc : q.Contracts a b)
    (π : K.Proj H) {s t : Set K.V} (hs : K.Linked s) (ht : K.Linked t)
    (hs' : s.Nonempty) (ht' : t.Nonempty) (hd : Disjoint s t)
    (hu : s ∪ t = {i | π i = q a})
    (ha : ∀ x, q x ≠ q a → (G.edge a x ↔ K.Touch s {i | π i = q x}))
    (hb : ∀ x, q x ≠ q a → (G.edge b x ↔ K.Touch t {i | π i = q x})) :
    ∃ f : K.Proj G, ∀ i, q (f i) = π i := by
  classical
  let w (x : G.V) := if x = a then s else if x = b then t else {i | π i = q x}
  have wa : w a = s := by simp [w]
  have wb : w b = t := by simp [w, hc.ne.symm]
  have wo {x} (h : q x ≠ q a) : w x = {i | π i = q x} := by
    have h₁ : x ≠ a := fun he ↦ h (congrArg q he)
    have h₂ : x ≠ b := fun he ↦ h ((congrArg q he).trans hc.eq.symm)
    simp [w, h₁, h₂]
  have hi {i x} (h : i ∈ w x) : π i = q x := by
    by_cases hx : q x = q a
    · rw [hx]
      change i ∈ {i | π i = q a}
      rw [← hu]
      rcases hc.pair hx with rfl | rfl
      · exact Or.inl (wa ▸ h)
      · exact Or.inr (wb ▸ h)
    · rw [wo hx] at h
      exact h
  have cover (i) : ∃ x, i ∈ w x := by
    by_cases h : π i = q a
    · have h' : i ∈ s ∪ t := hu.symm ▸ (show i ∈ {i | π i = q a} from h)
      exact h'.elim (fun hi ↦ ⟨a, wa.symm ▸ hi⟩) fun hi ↦ ⟨b, wb.symm ▸ hi⟩
    · obtain ⟨x, hx⟩ := q.onto (π i)
      exact ⟨x, by rw [wo (hx.symm ▸ h : q x ≠ q a)]; exact hx.symm⟩
  have unique {i x y} (hx : i ∈ w x) (hy : i ∈ w y) : x = y := by
    rcases hc.only ((hi hx).symm.trans (hi hy)) with h | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · exact h
    · exact (disjoint_left.mp hd (wa ▸ hx) (wb ▸ hy)).elim
    · exact (disjoint_left.mp hd (wa ▸ hy) (wb ▸ hx)).elim
  have conn (x) : K.Linked (w x) := by
    by_cases hx : q x = q a
    · rcases hc.pair hx with rfl | rfl
      · exact wa.symm ▸ hs
      · exact wb.symm ▸ ht
    · rw [wo hx]
      exact π.fibre _
  have onSide (x y) (hx : q x = q a) (hy : q y ≠ q a) :
      G.edge x y ↔ K.Touch (w x) (w y) := by
    rw [wo hy]
    rcases hc.pair hx with rfl | rfl
    · rw [wa]
      exact ha _ hy
    · rw [wb]
      exact hb _ hy
  have adj (x y) : G.edge x y ↔ K.Touch (w x) (w y) := by
    by_cases hx : q x = q a
    · by_cases hy : q y = q a
      · have he := (π.fibre _).touch hs' ht' hd hu
        obtain ⟨u, hu'⟩ := hs'
        obtain ⟨v, hv'⟩ := ht'
        rcases hc.pair hx with rfl | rfl <;> rcases hc.pair hy with rfl | rfl
        · rw [wa]
          exact iff_of_true (G.loop _) ⟨u, hu', u, hu', K.loop _⟩
        · rw [wa, wb]
          exact iff_of_true hc.edge he
        · rw [wa, wb]
          exact iff_of_true (G.flip hc.edge) (flip_touch.mp he)
        · rw [wb]
          exact iff_of_true (G.loop _) ⟨v, hv', v, hv', K.loop _⟩
      · exact onSide _ _ hx hy
    by_cases hy : q y = q a
    · exact (show G.edge x y ↔ G.edge y x from ⟨G.flip, G.flip⟩).trans
        ((onSide _ _ hy hx).trans flip_touch)
    rw [wo hx, wo hy]
    constructor
    · intro h
      obtain ⟨u, v, hu', hv', huv⟩ := π.lift (q.map h)
      exact ⟨u, hu', v, hv', huv⟩
    · rintro ⟨u, hu', v, hv', huv⟩
      obtain ⟨i, j, hi', hj', hij⟩ := q.lift (π.map huv)
      rwa [hc.unique hx (Eq.trans (Eq.symm hu') hi'.symm),
        hc.unique hy (Eq.trans (Eq.symm hv') hj'.symm)]
  obtain ⟨f, hf⟩ := Proj.of_blocks w cover unique conn adj
  exact ⟨f, fun i ↦ (hi ((hf _ _).mp rfl)).symm⟩

end Graph

end TopologyByExample.GraphInvolutions
