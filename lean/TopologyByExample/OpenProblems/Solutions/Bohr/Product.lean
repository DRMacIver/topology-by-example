/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.Bohr.Axis
public import TopologyByExample.OpenProblems.Solutions.Bohr.Transfer
import Mathlib.Data.Nat.Prime.Infinite
import Mathlib.Analysis.Normed.Group.Constructions
import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.Tactic.Linarith

/-!
# Removing the exceptional axis

We prove Lemma 4 of *A Bohr recurrent set of integers with a finitely
colorable distance graph*, Hexagon 2612.01885v1 (Ryan Alweiss, submitting
contributor), allowing 32 auxiliary colours. Take a new odd prime cycle
per axis. A step on axis a is accompanied by adding one at a and
subtracting one at a different axis b. The pigeonhole principle lets us
choose a and b whose images are close under every prescribed character.
Reading the cycle colour at the current level handles the exceptional axis.

This proof was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.Bohr

noncomputable section

private theorem close_pair (d : ℕ) {δ : ℝ} (hd : 0 < δ) :
    ∃ n : ℕ, 0 < n ∧ ∀ f : Fin n → Fin d → UnitAddCircle,
      ∃ i j, i ≠ j ∧ ∀ l, ‖f i l - f j l‖ < δ := by
  obtain ⟨S,_,hs,hcov⟩ := (isCompact_univ (X := Fin d → UnitAddCircle)).finite_cover_balls
    (half_pos hd)
  let _ := hs.fintype
  refine ⟨Fintype.card S + 1, Nat.succ_pos _, fun f ↦ ?_⟩
  have hf (i) : ∃ a : S, dist (f i) a.val < δ / 2 := by
    obtain ⟨a,ha,he⟩ := Set.mem_iUnion₂.mp (hcov (Set.mem_univ (f i)))
    exact ⟨⟨a,ha⟩,he⟩
  choose g hg using hf
  obtain ⟨i,j,hij,he⟩ := Fintype.exists_ne_map_eq_of_card_lt g (by rw [Fintype.card_fin]; omega)
  refine ⟨i,j,hij,fun l ↦ ?_⟩
  have hi := hg i
  rw [he] at hi
  rw [← dist_eq_norm]
  apply lt_of_le_of_lt (dist_le_pi_dist (f i) (f j) l)
  exact (dist_triangle_right _ _ (g j).val).trans_lt
    ((add_lt_add hi (hg j)).trans_eq (add_halves δ))

private theorem primes (n b : ℕ) (hb : 0 < b) :
    ∃ q : Fin n → ℕ, (∀ i, 2 < q i) ∧ (∀ i, Odd (q i)) ∧
      (Pairwise fun i j ↦ Nat.Coprime (q i) (q j)) ∧ ∀ i, Nat.Coprime b (q i) := by
  let P := {p : ℕ | Nat.Prime p ∧ b + 2 < p}
  have hi : P.Infinite := by
    apply Set.infinite_of_forall_exists_gt
    intro a
    obtain ⟨p,hp,h⟩ := Nat.exists_infinite_primes (a + b + 3)
    exact ⟨p,⟨h, by omega⟩,by omega⟩
  let e := Set.Infinite.natEmbedding P hi
  have h (i : ℕ) : Nat.Prime (e i).val ∧ b + 2 < (e i).val := (e i).property
  refine ⟨fun i ↦ (e i.val).val, fun i ↦ lt_trans (by omega) (h i.val).2,
    fun i ↦ (h i.val).1.odd_of_ne_two (by have := (h i.val).2; omega), ?_, ?_⟩
  · intro i j hij
    apply (Nat.coprime_primes (h i.val).1 (h j.val).1).mpr
    exact fun he ↦ hij (Fin.ext (e.injective (Subtype.ext he)))
  · intro i
    exact ((h i.val).1.coprime_iff_not_dvd.mpr (fun hd ↦
      (show b < (e i.val).val by have := (h i.val).2; omega).not_ge
        (Nat.le_of_dvd hb hd))).symm

private def three {p : ℕ} (x : ZMod p) : Fin 3 :=
  if x.val = 0 then 2 else ⟨x.val % 2, by omega⟩

private theorem three_step {p : ℕ} (hp : 2 < p) (x : ZMod p) :
    three (x + 1) ≠ three x := by
  have : Fact (1 < p) := ⟨by omega⟩
  have h := x.val_lt
  have hv : (x + 1).val = (x.val + 1) % p := by rw [ZMod.val_add, ZMod.val_one]
  by_cases hx : x.val + 1 < p
  · rw [Nat.mod_eq_of_lt hx] at hv
    unfold three
    split <;> split <;> intro e <;> have := congrArg Fin.val e <;> norm_num at this <;> omega
  have he : (x + 1).val = 0 := by rw [hv, show x.val + 1 = p by omega, Nat.mod_self]
  unfold three
  split <;> split <;> intro e <;> have := congrArg Fin.val e <;> norm_num at this <;> omega

private abbrev Palette := Fin 2 × Fin 32 × Fin 3

private theorem cyclic {G : Type} [AddCommGroup G] [Finite G] [IsAddCyclic G]
    (ho : Odd (Nat.card G)) (c : G → Palette) (d : ℕ) (ε : ℝ)
    (h : ∀ χ : Fin d → G →+ UnitAddCircle, ∃ s,
      (∀ i, ‖χ i s‖ < ε) ∧ ∀ x, c (x + s) ≠ c x) :
    ∃ (q : ℕ) (_ : NeZero q) (f : ZMod q → Fin 192), Odd q ∧
      ∀ χ : Fin d → ZMod q →+ UnitAddCircle, ∃ s,
        (∀ i, ‖χ i s‖ < ε) ∧ ∀ x, f (x + s) ≠ f x := by
  let e : ZMod (Nat.card G) ≃+ G := zmodAddCyclicAddEquiv inferInstance
  let a : Palette ≃ Fin 192 := Fintype.equivFinOfCardEq (by simp [Palette])
  refine ⟨Nat.card G, ⟨Nat.card_pos.ne'⟩, fun x ↦ a (c (e x)), ho, fun χ ↦ ?_⟩
  obtain ⟨s,hs,he⟩ := h fun i ↦ (χ i).comp e.symm.toAddMonoidHom
  refine ⟨e.symm s,hs,fun x hx ↦ he (e x) ?_⟩
  simpa using a.injective hx

private theorem odd_pi {ι : Type} [Finite ι] (V : ι → Type)
    [∀ i, Fintype (V i)] (h : ∀ i, Odd (Fintype.card (V i))) :
    Odd (Nat.card ((i : ι) → V i)) := by
  classical
  let _ := Fintype.ofFinite ι
  rw [Nat.card_eq_fintype_card, Fintype.card_pi]
  exact Finset.prod_induction _ Odd (fun _ _ a b ↦ a.mul b) odd_one (fun i _ ↦ h i)

/-- Passing from the single exceptional axis to a fixed bound of 192 colours. -/
public theorem cyclic_of_axes
    (h : ∀ (n d : ℕ) (δ : ℝ), 0 < n → 0 < δ → AxisTests n d δ) :
    CyclicTests 192 := by
  classical
  intro d ε he
  obtain ⟨n,hn,hclose⟩ := close_pair d (half_pos he)
  obtain ⟨V,inst,fin,cy,B,t,g,hodd,hcop,hr,hedge⟩ := h n d (ε/2) hn (half_pos he)
  let X := (i : Fin n) → V i
  have hx : IsAddCyclic X := cyclic_pi V hcop
  obtain ⟨q,hq,ho,hpair,hprime⟩ := primes n (Nat.card X) Nat.card_pos
  let W (i : Fin n) := ZMod (q i)
  have hnz (i : Fin n) : NeZero (q i) := ⟨by have := hq i; omega⟩
  let Y := (i : Fin n) → W i
  have hw (i) : Fintype.card (W i) = q i := ZMod.card _
  have hy : IsAddCyclic Y := cyclic_pi W (by simpa only [hw])
  have hp : Nat.Coprime (Nat.card X) (Nat.card Y) := by
    unfold Y
    rw [Nat.card_eq_fintype_card (α := (i : Fin n) → W i), Fintype.card_pi,
      Nat.coprime_prod_right_iff]
    exact fun i _ ↦ by rw [hw]; exact hprime i
  have hxy : IsAddCyclic (X × Y) := AddGroup.isAddCyclic_prod_iff.mpr ⟨hx,hy,hp⟩
  have hod : Odd (Nat.card (X × Y)) := by
    rw [Nat.card_prod]
    exact (odd_pi V hodd).mul (odd_pi W (fun i ↦ by rw [hw]; exact ho i))
  let col (x : X × Y) : Palette :=
    (⟨(t x.1).val % 2, by omega⟩, g x.1, three (x.2 (t x.1)))
  apply cyclic hod col
  intro χ
  let e (i : Fin n) : Y := Pi.single i 1
  obtain ⟨i,j,hij,he'⟩ := hclose fun i l ↦ χ l (0,e i)
  let emb : V i →+ X × Y := (AddMonoidHom.inl X Y).comp (AddMonoidHom.single V i)
  obtain ⟨s,hs,hsmall⟩ := hr i (fun l ↦ (χ l).comp emb)
  refine ⟨(Pi.single i s, e i - e j), ?_, ?_⟩
  · intro l
    have heq : (Pi.single i s, e i - e j) = emb s + ((0,e i) - (0,e j)) := by
      ext <;> simp [emb]
      rfl
    rw [heq, map_add, map_sub]
    exact (norm_add_le _ _).trans_lt
      ((add_lt_add (hsmall l) (he' l)).trans_eq (add_halves ε))
  · rintro ⟨v,w⟩ hc
    let v' := v + Pi.single i s
    have hc' : (t v').val % 2 = (t v).val % 2 :=
      congrArg (fun c : Palette ↦ c.1.val) hc
    obtain ⟨h1,h2,hh⟩ := hedge i s hs v
    change (t v).val ≤ (t v').val + 1 at h1
    change (t v').val ≤ (t v).val + 1 at h2
    have ht : t v = t v' := Fin.ext (by omega)
    have hi : t v = i := by
      by_contra hne
      exact hh ht hne (congrArg (fun c : Palette ↦ c.2.1) hc).symm
    have hw' : three ((w + (e i - e j)) (t v')) = three (w (t v)) :=
      congrArg (fun c : Palette ↦ c.2.2) hc
    rw [← ht,hi] at hw'
    apply three_step (hq i) (w i)
    change three (w i + ((Pi.single i 1 : (l : Fin n) → W l) i -
      (Pi.single j 1 : (l : Fin n) → W l) i)) = _ at hw'
    simpa [Pi.single_eq_of_ne hij] using hw'

end
end TopologyByExample.OpenProblems.Solutions.Bohr
