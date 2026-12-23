/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Stage

/-!
# Linked generic sets from a Cohen real

The poset of linked sets of a tower given by a sequence in a model `N` is countable. We read a set
`x` of natural numbers as a run through a numbering of the quadruples: a counter is raised as long
as the digits are zero; at a digit one the run passes to the quadruple whose number is in the
counter, if this is a linked quadruple which extends the present one, and the counter starts again.
If `x` meets the dense sets of finite binary sequences in `N`, then the run meets the dense sets of
the poset in `N`, and its limit is a quadruple of linked sets as required in the killing step.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set Filter

namespace TopologyByExample.TrivialAutomorphisms

open OpenProblems.Solutions.OcaTrivial Forcing Forcing.FilterMiller

/-- The set `x` agrees with the finite set `s.2` below `s.1`. -/
@[expose] def Reads (x : Set ℕ) (s : ℕ × Finset ℕ) : Prop := ∀ i, i < s.1 → (i ∈ x ↔ i ∈ s.2)

/-- The set `x` is Cohen generic over `N`: it meets each dense set in `N` of finite binary
sequences. A sequence is given by its length and a finite set. -/
@[expose] def CohenOver (N : Set ZFSet.{u}) (x : Set ℕ) : Prop :=
  ∀ D : Set (ℕ × Finset ℕ), Real N D →
    (∀ s : ℕ × Finset ℕ, ∃ s' ∈ D, s.1 ≤ s'.1 ∧ ∀ i, i < s.1 → (i ∈ s'.2 ↔ i ∈ s.2)) →
      ∃ s ∈ D, Reads x s

/-- The numbers of quadruples. -/
abbrev Quad : Type := Idx × Idx × Idx × Idx

section Run

variable {S : Set (Quad × Quad)} {x y : Set ℕ}

open Classical in
/-- One step of the run: `S` consists of the pairs `(q, q')` such that `q'` may follow `q`. -/
@[expose] noncomputable def step (S : Set (Quad × Quad)) (b : Prop) (v : Quad × ℕ) : Quad × ℕ :=
  if b then (if (v.1, (Coded.dec v.2 : Quad)) ∈ S then (Coded.dec v.2, 0) else (v.1, 0))
  else (v.1, v.2 + 1)

/-- The state of the run after `n` digits of `x`. -/
@[expose] noncomputable def run (S : Set (Quad × Quad)) (q₀ : Quad) (x : Set ℕ) (n : ℕ) :
    Quad × ℕ :=
  Nat.rec (motive := fun _ ↦ Quad × ℕ) (q₀, 0) (fun k v ↦ step S (k ∈ x) v) n

variable {q₀ : Quad}

theorem run_succ (n : ℕ) : run S q₀ x (n + 1) = step S (n ∈ x) (run S q₀ x n) := rfl

theorem run_congr {n : ℕ} (h : ∀ i, i < n → (i ∈ x ↔ i ∈ y)) : run S q₀ x n = run S q₀ y n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [run_succ, run_succ, ih fun i hi ↦ h i (hi.trans n.lt_succ_self),
      propext (h n n.lt_succ_self)]

theorem step_one {v : Quad × ℕ} : step S True v = (v.1, 0) ∨
    (v.1, (step S True v).1) ∈ S ∧ (step S True v).2 = 0 := by
  by_cases h : (v.1, (Coded.dec v.2 : Quad)) ∈ S
  · exact .inr (by simp only [step, ite_true, h, and_true])
  · exact .inl (by simp only [step, ite_true, h, ite_false])

/-- A reflexive and transitive relation containing `S` holds between the states of a run. -/
theorem run_mono {r : Quad → Quad → Prop} (hr : ∀ q, r q q)
    (ht : ∀ q q' q'', r q q' → r q' q'' → r q q'') (hS : ∀ p ∈ S, r p.1 p.2) {n m : ℕ}
    (h : n ≤ m) : r (run S q₀ x n).1 (run S q₀ x m).1 := by
  induction m, h using Nat.le_induction with
  | base => exact hr _
  | succ m _ ih =>
    refine ht _ _ _ ih ?_
    rw [run_succ]
    unfold step
    split_ifs with h1 h2
    exacts [hS _ h2, hr _, hr _]

/-- A property which `S` passes on holds along a run. -/
theorem run_mem {P : Quad → Prop} (h₀ : P q₀) (hS : ∀ p ∈ S, P p.2) (n : ℕ) :
    P (run S q₀ x n).1 := by
  induction n with
  | zero => exact h₀
  | succ n ih =>
    rw [run_succ]
    unfold step
    split_ifs with h1 h2
    exacts [hS _ h2, ih, ih]

private theorem run_zeros {n k : ℕ} (hk : ∀ i, n ≤ i → i < n + k → i ∉ x) :
    run S q₀ x (n + k) = ((run S q₀ x n).1, (run S q₀ x n).2 + k) := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [← add_assoc, run_succ, ih fun i h1 h2 ↦ hk i h1 (by omega), step,
      ite_eq_right (hk (n + k) (by omega) (by omega))]
    rfl

/-- Every finite sequence has an extension whose run ends in a given quadruple which may follow the
quadruple reached after one more digit one. -/
theorem exists_reach (n : ℕ) (F : Finset ℕ) :
    ∃ q, (q = (run S q₀ F n).1 ∨ ((run S q₀ F n).1, q) ∈ S) ∧ ∀ q', (q, q') ∈ S →
      ∃ (m : ℕ) (F' : Finset ℕ), n ≤ m ∧ (∀ i, i < n → (i ∈ F' ↔ i ∈ F)) ∧
        (run S q₀ F' m).1 = q' := by
  classical
  refine ⟨(step S True (run S q₀ F n)).1, ?_, fun q' hq' ↦ ?_⟩
  · rcases step_one (S := S) (v := run S q₀ F n) with h | h
    exacts [.inl (by rw [h]), .inr h.1]
  · let k : ℕ := Coded.enc q'
    let F' : Finset ℕ := F.filter (· < n) ∪ {n, n + 1 + k}
    have hF' (i : ℕ) : i ∈ F' ↔ (i ∈ F ∧ i < n) ∨ i = n ∨ i = n + 1 + k := by
      simp only [F', Finset.mem_union, Finset.mem_filter, Finset.mem_insert, Finset.mem_singleton]
    have hlt (i : ℕ) (hi : i < n) : i ∈ F' ↔ i ∈ F := by
      rw [hF']
      exact ⟨fun h ↦ h.elim (·.1) fun h ↦ by omega, fun h ↦ .inl ⟨h, hi⟩⟩
    have h1 : run S q₀ F' (n + 1) = ((step S True (run S q₀ F n)).1, 0) := by
      rw [run_succ, run_congr (y := (F : Set ℕ)) fun i hi ↦ by exact_mod_cast hlt i hi,
        eq_true (show n ∈ (F' : Set ℕ) from Finset.mem_coe.mpr ((hF' n).mpr (.inr (.inl rfl))))]
      rcases step_one (S := S) (v := run S q₀ F n) with h | h
      exacts [by rw [h], Prod.ext rfl h.2]
    have h2 := run_zeros (S := S) (q₀ := q₀) (x := (F' : Set ℕ)) (n := n + 1) (k := k)
      fun i h3 h4 h5 ↦ by
        have := (hF' i).mp (Finset.mem_coe.mp h5)
        omega
    refine ⟨n + 1 + k + 1, F', by omega, hlt, ?_⟩
    rw [run_succ, h2, h1, eq_true (show n + 1 + k ∈ (F' : Set ℕ) from
      Finset.mem_coe.mpr ((hF' _).mpr (.inr (.inr rfl))))]
    have h3 : (Coded.dec (0 + k) : Quad) = q' := by rw [zero_add]; exact Coded.dec_enc q'
    generalize (step S True (run S q₀ F n)).1 = q at hq' ⊢
    simp only [step, ite_true, h3, hq']

end Run

section Generic

variable {N : Set ZFSet.{u}} [TransitiveModel N] {t : ℕ → Cond} {E : Set ℕ}

/-- The pairs of numbers of linked quadruples such that the second extends the first. -/
@[expose] def follows (t : ℕ → Cond) (E : Set ℕ) : Set (Quad × Quad) :=
  {p | quad t p.2 ∈ linkedPoset (range t) E ∧ ∀ k, Extends (quad t p.2 k) (quad t p.1 k)}

theorem TowerIn.real_follows (ht : TowerIn N t) (hE : Real N E) : Real N (follows t E) :=
  have hv : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (Quad × Quad) (ρ 0)) := .ofDef (.var 0)
  STerm.real (.setOf (.and (ht.linked_def hE hv.snd) (ht.extendsQuad_def hv.snd hv.fst)))

/-- The states of a run are definable from the sequence. -/
theorem run_def {S : Set (Quad × Quad)} (hS : Real N S) (q₀ : Quad)
    {X : (ℕ → ZFSet.{u}) → Set ℕ} {n : (ℕ → ZFSet.{u}) → ℕ} (hX : STerm N X) (hn : Term N n) :
    Term N (fun ρ ↦ run S q₀ (X ρ) (n ρ)) := by
  classical
  have hv : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (Quad × ℕ) (ρ 1)) := .ofDef (.var 1)
  have hd : Term N (fun ρ : ℕ → ZFSet.{u} ↦
      (Coded.dec (de (Quad × ℕ) (ρ 1)).2 : Quad)) := hv.snd.dec
  have hs : Term N (fun ρ : ℕ → ZFSet.{u} ↦
      step S (de ℕ (ρ 0) ∈ X (fun n ↦ ρ (n + 2))) (de (Quad × ℕ) (ρ 1))) :=
    .ite (Term.mem (.ofDef (.var 0)) hX.shift.shift)
      (.ite (Term.mem (hv.fst.prodMk hd) (.const hS)) (hd.prodMk (.const 0))
        (hv.fst.prodMk (.const 0))) (hv.fst.prodMk hv.snd.succ)
  exact Term.natRec (s := fun k v ρ ↦ step S (k ∈ X ρ) v) (.const (q₀, 0)) hs hn

omit [TransitiveModel N] in
/-- The number of the quadruple of empty conditions. -/
private theorem exists_start (ht : TowerIn N t) :
    ∃ q₀, quad t q₀ = (fun _ ↦ (∅, ∅)) ∧ quad t q₀ ∈ linkedPoset (range t) E := by
  have he : ((∅, ∅) : Cond) ∈ towerPoset (range t) :=
    ⟨Subset.rfl, _, ht.tower.empty, .refl _, .of_forall fun _ h ↦ h.elim⟩
  obtain ⟨q₀, hq₀⟩ := exists_quad (Q := fun _ ↦ (∅, ∅)) ht.sub fun _ ↦ he
  refine ⟨q₀, hq₀, hq₀ ▸ ⟨fun _ ↦ he, fun _ ↦ rfl, fun _ ↦ ∅, ⟨?_, ?_⟩, fun _ _ h ↦ h.elim⟩⟩
  · simp only [inter_self]
  · simp only [union_self]

/-- **Four linked generic sets from one Cohen real.** Let `x` be Cohen generic over `N`, and let
`N'` be a larger model which contains `x`. Then `N'` contains four linked sets which meet all dense
sets in `N` of the poset of linked sets. -/
theorem TowerIn.exists_linked (ht : TowerIn N t) (hE : Real N E)
    (hf : ∀ k, ((t k).1 ∩ E).Finite) {N' : Set ZFSet.{u}} [TransitiveModel N'] (hN : N ⊆ N')
    {x : Set ℕ} (hx : CohenOver N x) (hxN : Real N' x) :
    ∃ Z : Fin 4 → Set ℕ, Linked E Z ∧ (∀ k, Real N' (Z k)) ∧
      ∀ D ∈ quadFamilies N t, IsDenseQuad (range t) E D → ∃ Q ∈ D, ∀ k, Fits (Q k) (Z k) := by
  classical
  have hT := ht.tower
  have hfin : ∀ s ∈ range t, (s.1 ∩ E).Finite := by rintro _ ⟨k, rfl⟩; exact hf k
  obtain ⟨q₀, hq₀, hq₀L⟩ := exists_start (E := E) ht
  have hS := ht.real_follows hE
  let f (n : ℕ) : Quad := (run (follows t E) q₀ x n).1
  have hL (y : Set ℕ) (n : ℕ) :
      quad t (run (follows t E) q₀ y n).1 ∈ linkedPoset (range t) E :=
    run_mem (P := fun q ↦ quad t q ∈ linkedPoset (range t) E) hq₀L
      (fun p (hp : p ∈ follows t E) ↦ hp.1) n
  have hmono {n m : ℕ} (h : n ≤ m) (k : Fin 4) : Extends (quad t (f m) k) (quad t (f n) k) :=
    run_mono (r := fun q q' ↦ ∀ k, Extends (quad t q' k) (quad t q k)) (fun _ _ ↦ .refl _)
      (fun _ _ _ h1 h2 k ↦ (h2 k).trans (h1 k)) (fun p (hp : p ∈ follows t E) ↦ hp.2) h k
  -- the run meets the dense sets
  have hmeet (D : Set (Fin 4 → Cond)) (hD : D ∈ quadFamilies N t)
      (hd : IsDenseQuad (range t) E D) : ∃ n, quad t (f n) ∈ D := by
    have hD : Real N {q | quad t q ∈ D} := hD
    have hv : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × Finset ℕ) (ρ 0)) := .ofDef (.var 0)
    have hR : Real N {s : ℕ × Finset ℕ |
        (run (follows t E) q₀ {i | i ∈ s.2} s.1).1 ∈ {q | quad t q ∈ D}} :=
      STerm.real (.setOf (Term.mem (run_def hS q₀
        (.setOf (Term.finMem (.ofDef (.var 0)) hv.snd.shift)) hv.fst).fst (.const hD)))
    obtain ⟨s, hs, h⟩ := hx _ hR fun s ↦ by
      obtain ⟨q, hq, h⟩ := exists_reach (S := follows t E) (q₀ := q₀) s.1 s.2
      have hqL : quad t q ∈ linkedPoset (range t) E := by
        rcases hq with rfl | hq
        exacts [hL _ _, hq.1]
      obtain ⟨Q, hQ, hQq⟩ := hd.2 _ hqL
      obtain ⟨q', rfl⟩ := exists_quad ht.sub (hd.1 hQ).1
      obtain ⟨m, F', h1, h2, h3⟩ := h q' ⟨hd.1 hQ, hQq⟩
      refine ⟨(m, F'), ?_, h1, h2⟩
      change quad t (run (follows t E) q₀ (F' : Set ℕ) m).1 ∈ D
      rwa [h3]
    refine ⟨s.1, ?_⟩
    have he := run_congr (S := follows t E) (q₀ := q₀) h
    change quad t (run (follows t E) q₀ x s.1).1 ∈ D
    rw [he]
    exact hs
  let Z (k : Fin 4) : Set ℕ := {i | ∃ n, i ∈ (quad t (f n) k).2}
  have hZ (n : ℕ) (k : Fin 4) : Fits (quad t (f n) k) (Z k) := by
    intro i hi
    refine ⟨fun ⟨m, hm⟩ ↦ ?_, fun h ↦ ⟨n, h⟩⟩
    have h1 := (hmono (le_max_left n m) k).2 i hi
    have h2 := (hmono (le_max_right n m) k).2 i (((hL x m).1 k).1 hm)
    exact h1.mp (h2.mpr hm)
  have hdom (i : ℕ) : ∃ n, ∀ k, i ∈ (quad t (f n) k).1 := by
    let D : Set (Fin 4 → Cond) := {Q | Q ∈ linkedPoset (range t) E ∧ ∀ k, i ∈ (Q k).1}
    have hv : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de Quad (ρ 0)) := .ofDef (.var 0)
    have hD : Real N {q : Quad | quad t q ∈ linkedPoset (range t) E ∧ i ∈ (cond t q.1).1 ∧
        i ∈ (cond t q.2.1).1 ∧ i ∈ (cond t q.2.2.1).1 ∧ i ∈ (cond t q.2.2.2).1} :=
      STerm.real (.setOf (.and (ht.linked_def hE hv) (.and (ht.mem_dom hv.fst (.const i))
        (.and (ht.mem_dom hv.snd.fst (.const i)) (.and (ht.mem_dom hv.snd.snd.fst (.const i))
          (ht.mem_dom hv.snd.snd.snd (.const i)))))))
    -- add the point to the four domains one after another
    have hd : IsDenseQuad (range t) E D := by
      refine ⟨fun Q hQ ↦ hQ.1, fun Q hQ ↦ ?_⟩
      have hadd (k : Fin 4) (Q : Fin 4 → Cond) (hQ : Q ∈ linkedPoset (range t) E) :
          ∃ Q' ∈ linkedPoset (range t) E, (∀ l, Extends (Q' l) (Q l)) ∧ i ∈ (Q' k).1 := by
        by_cases hi : i ∈ (Q k).1
        · exact ⟨Q, hQ, fun _ ↦ .refl _, hi⟩
        · obtain ⟨h1, h2⟩ := extend_mem (hQ.1 k) (finite_singleton i)
            (disjoint_singleton_left.mpr hi) ∅
          obtain ⟨Q', h3, h4, h5⟩ := exists_linked_extension hfin hQ k h1 h2
          exact ⟨Q', h3, h4, h5 ▸ .inr rfl⟩
      obtain ⟨Q₀, h0, e0, m0⟩ := hadd 0 Q hQ
      obtain ⟨Q₁, h1, e1, m1⟩ := hadd 1 Q₀ h0
      obtain ⟨Q₂, h2, e2, m2⟩ := hadd 2 Q₁ h1
      obtain ⟨Q₃, h3, e3, m3⟩ := hadd 3 Q₂ h2
      exact ⟨Q₃, ⟨h3, forall_fin_four.mpr ⟨(e3 0).1 ((e2 0).1 ((e1 0).1 m0)),
        (e3 1).1 ((e2 1).1 m1), (e3 2).1 m2, m3⟩⟩,
        fun l ↦ (e3 l).trans ((e2 l).trans ((e1 l).trans (e0 l)))⟩
    obtain ⟨n, hn⟩ := hmeet D (by
      change Real N _
      convert hD using 1
      ext q
      exact and_congr_right fun _ ↦ forall_fin_four) hd
    exact ⟨n, hn.2⟩
  refine ⟨Z, ⟨?_, ?_⟩, fun k ↦ ?_, fun D hD hd ↦ ?_⟩
  · ext i
    refine and_congr_left fun hi ↦ ?_
    obtain ⟨n, hn⟩ := hdom i
    obtain ⟨-, -, W, hW, hWQ⟩ := hL x n
    have h := Set.ext_iff.mp hW.1 i
    simp only [mem_inter_iff, hi, and_true] at h ⊢
    rw [hZ n 2 i (hn 2), hZ n 0 i (hn 0), hZ n 1 i (hn 1), ← hWQ 2 i (hn 2), ← hWQ 0 i (hn 0),
      ← hWQ 1 i (hn 1)]
    exact h
  · ext i
    refine and_congr_left fun hi ↦ ?_
    obtain ⟨n, hn⟩ := hdom i
    obtain ⟨-, -, W, hW, hWQ⟩ := hL x n
    have h := Set.ext_iff.mp hW.2 i
    simp only [mem_inter_iff, mem_union, hi, and_true] at h ⊢
    rw [hZ n 3 i (hn 3), hZ n 0 i (hn 0), hZ n 1 i (hn 1), ← hWQ 3 i (hn 3), ← hWQ 0 i (hn 0),
      ← hWQ 1 i (hn 1)]
    exact h
  · have ht' : TowerIn N' t := ⟨hN ht.dom, hN ht.val, ht.sub, ht.tower⟩
    have hr : Term N' (fun ρ : ℕ → ZFSet.{u} ↦ (run (follows t E) q₀ x (de ℕ (ρ 0))).1) :=
      (run_def (hN hS) q₀ (.const hxN) (.ofDef (.var 0))).fst
    have hw : Term N' (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ 1)) := .ofDef (.var 1)
    fin_cases k
    · exact STerm.real (.setOf (ex_coded (ht'.mem_val hr.fst hw)))
    · exact STerm.real (.setOf (ex_coded (ht'.mem_val hr.snd.fst hw)))
    · exact STerm.real (.setOf (ex_coded (ht'.mem_val hr.snd.snd.fst hw)))
    · exact STerm.real (.setOf (ex_coded (ht'.mem_val hr.snd.snd.snd hw)))
  · obtain ⟨n, hn⟩ := hmeet D hD hd
    exact ⟨_, hn, hZ n⟩

/-- **The killing step at a stage.** Let `N ⊆ N'` be models, let the tower, the set `E` almost
disjoint from its members, and the name `Y` be in `N`, and let `N'` contain a Cohen real over `N`.
Let `Φ` be an automorphism of the sets of natural numbers in `N'` modulo finite sets which maps the
sets in `N` onto the sets in `N`. If no relation in `N` induces `Φ` on the subsets of `E` in `N`,
then `N'` contains a set `X` which codes the tower, all finite changes of which decide `Y`, and
such that `Φ (X ∩ E)` differs in infinitely many points of `Φ E` from the value of `Y` at every
finite change of `X`. -/
theorem TowerIn.exists_killing (ht : TowerIn N t) (hE : Real N E)
    (hf : ∀ k, ((t k).1 ∩ E).Finite) {N' : Set ZFSet.{u}} [TransitiveModel N'] (hN : N ⊆ N')
    {x : Set ℕ} (hx : CohenOver N x) (hxN : Real N' x) {Y : Name} (hY : NameIn N t Y)
    (hc : Y.Coherent (towerPoset (range t)))
    (hd : ∀ j, ∀ p ∈ towerPoset (range t), ∃ q ∈ towerPoset (range t), Extends q p ∧
      (Y.yes q j ∨ Y.no q j))
    {Φ : Set ℕ → Set ℕ} (hΦ : PartialAut Φ {A | Real N' A})
    (hm : ∀ A, Real N A → Real N (Φ A)) (hs : ∀ A, Real N A → ∃ B, Real N B ∧ Φ B =* A)
    (hn : ¬ ∃ g : ℕ → Set ℕ, Real N {p : ℕ × ℕ | p.2 ∈ g p.1} ∧ (∀ i, (g i).Finite) ∧
      ∀ Δ, Real N Δ → Δ ⊆ E → addMap g Δ =* Φ Δ) :
    ∃ X, Real N' X ∧ Codes X (range t) ∧
      (∀ X', (symmDiff X X').Finite → Y.Decided (towerPoset (range t)) X') ∧
      ∀ ρ : Set ℕ, ρ.Finite →
        ¬ Φ (X ∩ E) =* Y.val (towerPoset (range t)) (symmDiff X ρ) ∩ Φ E := by
  obtain ⟨Z, h1, h2, h3⟩ := ht.exists_linked hE hf hN hx hxN
  obtain ⟨Z', h4, k, h5, h6⟩ := exists_generic_of_linked (ht.ground hE hf hY hc hm hs)
    (ht.groundQuads hE hf hY hd) hΦ (fun _ h ↦ hN h) h1 h2 h3 fun ⟨ρ, hρ, p, hp, m, h7, _, h8⟩ ↦ by
      obtain ⟨i, rfl⟩ := exists_cond ht.sub hp
      exact hn ⟨_, ht.real_follow hE (hm E hE) (hY.shift hρ) i m, h7, h8⟩
  exact ⟨Z' k, h5, h4.codes k, h4.decided k, h6⟩

end Generic

end TopologyByExample.TrivialAutomorphisms
