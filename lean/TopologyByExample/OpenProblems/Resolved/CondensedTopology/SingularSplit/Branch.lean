/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Thin
public import TopologyByExample.Forcing.AutomorphismModels.Run
import TopologyByExample.Forcing.AutomorphismModels.CohenReal
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.CreatureQSet.Fusion
import TopologyByExample.Forcing.FiniteNorm.Decide
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Cohen branches through a countable good set of attempts

Let `S` be a countable good set of attempts in a model `V`. It is described by a single real `c` of
`V`. Let `N` be any model which contains `c`, and let `x` be a Cohen real over `N`. Then `x` gives a
decreasing sequence of attempts in `S` which meets every requirement. Each entry which is fresh at
some place of the sequence obtains a value which differs from every real of `N`. The models `V` and
`N` need not be comparable. In applications `c` is found first, and `N` is chosen afterwards.

This file was written by Claude (Anthropic's AI model) working under the direction of Deklan
Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitOrder

open Forcing Forcing.TransitiveModel Forcing.FilterMiller TrivialAutomorphisms

variable {V N : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel N]

/-- The run given by a Cohen real meets the dense sets of the model at arbitrarily late places. -/
theorem run_meets {S : Set (Quad × Quad)} (hS : Real N S) (hr : ∀ q, (q, q) ∈ S)
    (ht : ∀ p q r, (p, q) ∈ S → (q, r) ∈ S → (p, r) ∈ S) (q₀ : Quad) {x : Set ℕ}
    (hx : CohenOver N x) {D : Set Quad} (hD : Real N D)
    (hd : ∀ q, (q₀, q) ∈ S → ∃ q' ∈ D, (q, q') ∈ S) (k : ℕ) :
    ∃ n, k ≤ n ∧ (run S q₀ x n).1 ∈ D := by
  classical
  have hv : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × Finset ℕ) (ρ 0)) := .ofDef (.var 0)
  have hR : Real N {s : ℕ × Finset ℕ | k ≤ s.1 ∧ (run S q₀ {i | i ∈ s.2} s.1).1 ∈ D} :=
    STerm.real (.setOf (.and (Term.le (.const k) hv.fst) (Term.mem (run_def hS q₀
      (.setOf (Term.finMem (.ofDef (.var 0)) hv.snd.shift)) hv.fst).fst (.const hD))))
  obtain ⟨s, hs, h⟩ := hx _ hR fun s ↦ by
    obtain ⟨q, hq, h⟩ := exists_reach (S := S) (q₀ := q₀) (max s.1 k) s.2
    have h0 : (q₀, (run S q₀ (s.2 : Set ℕ) (max s.1 k)).1) ∈ S :=
      run_mono (r := fun a b ↦ (a, b) ∈ S) hr ht (fun _ h ↦ h) (Nat.zero_le _)
    have hq0 : (q₀, q) ∈ S := by
      rcases hq with rfl | hq
      exacts [h0, ht _ _ _ h0 hq]
    obtain ⟨q', hq', hqq⟩ := hd q hq0
    obtain ⟨m, F', h1, h2, h3⟩ := h q' hqq
    refine ⟨(m, F'), ⟨(le_max_right _ _).trans h1, ?_⟩, (le_max_left _ _).trans h1,
      fun i hi ↦ h2 i (hi.trans_le (le_max_left _ _))⟩
    change (run S q₀ (F' : Set ℕ) m).1 ∈ D
    rwa [h3]
  refine ⟨s.1, hs.1, ?_⟩
  rw [run_congr (S := S) (q₀ := q₀) h]
  exact hs.2

namespace Attempts

variable {A : Attempts V} {S σ : ZFSet.{u}}

/-- A decreasing sequence of attempts in `S` which meets every requirement, whose fresh entries
differ from all reals of `N`, and whose digits can be read in `N'`. -/
structure Branch (A : Attempts V) (N N' : Set ZFSet.{u}) (S σ : ZFSet.{u}) (t : ℕ → ZFSet.{u}) :
    Prop where
  mem : ∀ n, t n ∈ S
  zero : t 0 = σ
  anti : ∀ m n, m ≤ n → A.Le (t n) (t m)
  meets : ∀ r : ℕ, ∃ n, A.Req (en r) (t n)
  fresh : ∀ j m : ℕ, A.Fresh (t m) (en j) → ∀ y : Set ℕ, Real N y → ∃ n, m ≤ n ∧ ∃ i : ℕ,
    (A.Ev (t n) (en j) (ZFSet.pair (en i) (zfNat 1)) ∧ i ∉ y) ∨
      (A.Ev (t n) (en j) (ZFSet.pair (en i) (zfNat 0)) ∧ i ∈ y)
  read : Real N' {p : ℕ × ℕ × ℕ |
    ∃ m, A.Ev (t m) (en p.1) (ZFSet.pair (en p.2.1) (en p.2.2))}

/-- The type of the codes: a kind, two attempts and three numbers. -/
abbrev Code : Type := ℕ × Quad × Quad × ℕ × ℕ × ℕ

/-- The code of a countable family of attempts. -/
def code (A : Attempts V) (f : Quad → ZFSet.{u}) : Set Code :=
  {c | (c.1 = 0 ∧ A.Le (f c.2.2.1) (f c.2.1)) ∨
    (c.1 = 1 ∧ A.Req (en c.2.2.2.1) (f c.2.2.1)) ∨
    (c.1 = 2 ∧ A.Fresh (f c.2.2.1) (en c.2.2.2.1)) ∨
    (c.1 = 3 ∧ A.Ev (f c.2.2.1) (en c.2.2.2.1)
      (ZFSet.pair (en c.2.2.2.2.1) (en c.2.2.2.2.2)))}

/-- **The branch.** A countable good set of attempts has a code such that every Cohen real over
every model which contains the code gives a branch. -/
theorem Good.exists_branch (hrefl : ∀ a ∈ A.T, A.Le a a) (hS : S ∈ V) (hST : S ⊆ A.T)
    (hc : IsCountableIn V S) (hg : A.Good S) (hσ : σ ∈ S) :
    ∃ c : Set Code, Real V c ∧ ∀ (N N' : Set ZFSet.{u}) [TransitiveModel N] [TransitiveModel N'],
      N ⊆ N' → Real N c → ∀ x : Set ℕ, CohenOver N x → Real N' x → ∃ t, A.Branch N N' S σ t := by
  classical
  obtain ⟨e, he, hef, hes⟩ := CreatureQSet.exists_repeating hS hc hσ
  obtain ⟨f, hf, hsurj, hdef⟩ : ∃ f : Quad → ZFSet.{u}, (∀ q, f q ∈ S) ∧
      (∀ a ∈ S, ∃ q, f q = a) ∧
        ∀ q : (ℕ → ZFSet.{u}) → Quad, Term V q → DefTerm V (fun ρ ↦ f (q ρ)) := by
    refine ⟨fun q ↦ apply e (en q), fun q ↦ apply_mem_codomain hef (en_mem_omega q),
      fun a ha ↦ ?_, fun q hq ↦ ?_⟩
    · obtain ⟨k, _, hk⟩ := hes a ha 0
      refine ⟨Coded.dec k, ?_⟩
      simp only [en, Coded.enc_dec]
      exact apply_eq_of_mem (isFunction_of_isFunc hef) hk
    have h1 : DefTerm V (fun ρ ↦ en.{u} (q ρ)) := .en hq
    zfdef [h1]
  have hfT (q : Quad) : f q ∈ A.T := hST (hf q)
  have hcV : Real V (A.code f) := by
    have hv : Term V (fun ρ : ℕ → ZFSet.{u} ↦ de Code (ρ 0)) := .ofDef (.var 0)
    have hn := hv.snd.snd.snd.fst
    have ha := hdef _ hv.snd.snd.fst
    refine STerm.real (.setOf (.or (.and (Term.eq hv.fst (.const 0))
      (A.def_le.app ha (hdef _ hv.snd.fst))) (.or (.and (Term.eq hv.fst (.const 1))
      (A.def_req.app (.en hn) ha)) (.or (.and (Term.eq hv.fst (.const 2))
      (A.def_fresh.app ha (.en hn))) (.and (Term.eq hv.fst (.const 3))
      (A.def_ev.app ha (.en hn) (.pair (.en hv.snd.snd.snd.snd.fst)
        (.en hv.snd.snd.snd.snd.snd))))))))
  refine ⟨_, hcV, fun N N' _ _ hNN hcN x hx hxN ↦ ?_⟩
  obtain ⟨q₀, rfl⟩ := hsurj _ hσ
  -- the relations read from the code
  let F : Set (Quad × Quad) := {p | A.Le (f p.2) (f p.1)}
  have hF : Real N F := by
    have hv : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (Quad × Quad) (ρ 0)) := .ofDef (.var 0)
    have h : Real N {p : Quad × Quad | ((0, p.1, p.2, 0, 0, 0) : Code) ∈ A.code f} :=
      STerm.real (.setOf (Term.mem (.prodMk (.const 0) (.prodMk hv.fst (.prodMk hv.snd
        (.const (0, 0, 0))))) (.const hcN)))
    convert h using 1
    ext p
    simp [F, code]
  have hR (r : ℕ) : Real N {q | A.Req (en r) (f q)} := by
    have hv : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de Quad (ρ 0)) := .ofDef (.var 0)
    have h : Real N {q : Quad | ((1, q₀, q, r, 0, 0) : Code) ∈ A.code f} :=
      STerm.real (.setOf (Term.mem (.prodMk (.const 1) (.prodMk (.const q₀) (.prodMk hv
        (.const (r, 0, 0))))) (.const hcN)))
    convert h using 1
    ext q
    simp [code]
  have hG (j : ℕ) : Real N {q | A.Fresh (f q) (en j)} := by
    have hv : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de Quad (ρ 0)) := .ofDef (.var 0)
    have h : Real N {q : Quad | ((2, q₀, q, j, 0, 0) : Code) ∈ A.code f} :=
      STerm.real (.setOf (Term.mem (.prodMk (.const 2) (.prodMk (.const q₀) (.prodMk hv
        (.const (j, 0, 0))))) (.const hcN)))
    convert h using 1
    ext q
    simp [code]
  have hE : Real N {p : Quad × ℕ × ℕ × ℕ |
      A.Ev (f p.1) (en p.2.1) (ZFSet.pair (en p.2.2.1) (en p.2.2.2))} := by
    have hv : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (Quad × ℕ × ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
    have h : Real N {p : Quad × ℕ × ℕ × ℕ | ((3, q₀, p) : Code) ∈ A.code f} :=
      STerm.real (.setOf (Term.mem (.prodMk (.const 3) (.prodMk (.const q₀) hv)) (.const hcN)))
    convert h using 1
    ext p
    simp [code]
  have hFr (q : Quad) : (q, q) ∈ F := hrefl _ (hfT q)
  have hFt (p q r : Quad) (h : (p, q) ∈ F) (h' : (q, r) ∈ F) : (p, r) ∈ F :=
    A.trans _ (hfT r) _ (hfT q) _ (hfT p) h' h
  let g (n : ℕ) : Quad := (run F q₀ x n).1
  have hmono {m n : ℕ} (h : m ≤ n) : A.Le (f (g n)) (f (g m)) :=
    run_mono (r := fun a b ↦ (a, b) ∈ F) hFr hFt (fun _ h ↦ h) h
  refine ⟨fun n ↦ f (g n), fun n ↦ hf _, rfl, fun m n h ↦ hmono h, fun r ↦ ?_,
    fun j m hm y hy ↦ ?_, ?_⟩
  · obtain ⟨n, _, hn⟩ := run_meets hF hFr hFt q₀ hx (hR r) (fun q _ ↦ by
      obtain ⟨b, hb, h, h'⟩ := (hg _ (hf q)).1 (en r) (en_mem_omega r)
      obtain ⟨q', rfl⟩ := hsurj _ hb
      exact ⟨q', h', h⟩) 0
    exact ⟨n, hn⟩
  · have hD : Real N {q | ¬ A.Fresh (f q) (en j) ∨ ∃ i : ℕ,
        (A.Ev (f q) (en j) (ZFSet.pair (en i) (en 1)) ∧ i ∉ y) ∨
          (A.Ev (f q) (en j) (ZFSet.pair (en i) (en 0)) ∧ i ∈ y)} := by
      have hv (k : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de Quad (ρ k)) := .ofDef (.var k)
      have hi : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ 0)) := .ofDef (.var 0)
      have hev (d : ℕ) : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦
          A.Ev (f (de Quad (ρ 1))) (en j) (ZFSet.pair (en (de ℕ (ρ 0))) (en d))) :=
        Term.mem (T := fun _ ↦ {p : Quad × ℕ × ℕ × ℕ |
          A.Ev (f p.1) (en p.2.1) (ZFSet.pair (en p.2.2.1) (en p.2.2.2))})
          (.prodMk (hv 1) (.prodMk (.const j) (.prodMk hi (.const d)))) (.const hE)
      exact STerm.real (.setOf (.or (Term.mem (T := fun _ ↦ {q | A.Fresh (f q) (en j)}) (hv 0)
        (.const (hG j))).not (ex_coded (.or (.and (hev 1) (Term.mem hi (.const hy)).not)
          (.and (hev 0) (Term.mem hi (.const hy)))))))
    obtain ⟨n, hmn, hn⟩ := run_meets hF hFr hFt q₀ hx hD (fun q _ ↦ by
      by_cases hfr : A.Fresh (f q) (en j)
      · obtain ⟨b, hb, c, hc, hbq, hcq, i, hi, d, hd, d', hd', hdd, h, h'⟩ :=
          (hg _ (hf q)).2 (en j) (en_mem_omega j) hfr
        obtain ⟨b, rfl⟩ := hsurj _ hb
        obtain ⟨c, rfl⟩ := hsurj _ hc
        obtain ⟨i, rfl⟩ : ∃ k : ℕ, i = en k := ⟨_, (en_de hi).symm⟩
        have hne : ∃ b' : Quad, (A.Ev (f b') (en j) (ZFSet.pair (en i) (zfNat 1)) ∧
            A.Le (f b') (f q)) := by
          rcases eq_of_mem_two hd with rfl | rfl <;> rcases eq_of_mem_two hd' with rfl | rfl
          exacts [(hdd rfl).elim, ⟨c, h', hcq⟩, ⟨b, h, hbq⟩, (hdd rfl).elim]
        have hne' : ∃ b' : Quad, (A.Ev (f b') (en j) (ZFSet.pair (en i) (zfNat 0)) ∧
            A.Le (f b') (f q)) := by
          rcases eq_of_mem_two hd with rfl | rfl <;> rcases eq_of_mem_two hd' with rfl | rfl
          exacts [(hdd rfl).elim, ⟨b, h, hbq⟩, ⟨c, h', hcq⟩, (hdd rfl).elim]
        by_cases hy : i ∈ y
        · obtain ⟨b', h, hq⟩ := hne'
          exact ⟨b', Or.inr ⟨i, Or.inr ⟨h, hy⟩⟩, hq⟩
        obtain ⟨b', h, hq⟩ := hne
        exact ⟨b', Or.inr ⟨i, Or.inl ⟨h, hy⟩⟩, hq⟩
      exact ⟨q, Or.inl hfr, hFr q⟩) m
    rcases hn with hn | hn
    · exact (hn (A.fresh_mono _ (en_mem_omega j) _ (hfT _) _ (hfT _) (hmono hmn) hm)).elim
    exact ⟨n, hmn, hn⟩
  have hv : Term N' (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ × ℕ) (ρ 1)) := .ofDef (.var 1)
  have hm : Term N' (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ 0)) := .ofDef (.var 0)
  have hgN : Term N' (fun ρ : ℕ → ZFSet.{u} ↦ g (de ℕ (ρ 0))) :=
    (run_def (hNN hF) q₀ (.const hxN) hm).fst
  exact STerm.real (.setOf (ex_coded (Term.mem (T := fun _ ↦ {p : Quad × ℕ × ℕ × ℕ |
    A.Ev (f p.1) (en p.2.1) (ZFSet.pair (en p.2.2.1) (en p.2.2.2))})
    (.prodMk hgN hv) (.const (hNN hE)))))

/-- **Reflection of runs along a Cohen real.** Let `g` be a run for a system of attempts in `V`,
where `g` is any external set. Below every member of `g` there is a countable good set in `V` with
a code in `V`, such that Cohen reals over models containing the code give branches. -/
theorem Run.exists_branch (hrefl : ∀ a ∈ A.T, A.Le a a) {g : Set ZFSet.{u}} (hg : A.Run g)
    (hσ : σ ∈ g) : ∃ S ∈ V, S ⊆ A.T ∧ ∃ c : Set Code, Real V c ∧
      ∀ (N N' : Set ZFSet.{u}) [TransitiveModel N] [TransitiveModel N'], N ⊆ N' → Real N c →
        ∀ x : Set ℕ, CohenOver N x → Real N' x → ∃ t, A.Branch N N' S σ t := by
  obtain ⟨S, hS, hST, hc, hσS, h⟩ := hg.countable hσ
  exact ⟨S, hS, hST, h.exists_branch hrefl hS hST hc hσS⟩

assert_standard_axioms Run.exists_branch

end Attempts

end TopologyByExample.OpenProblems.CondensedTopology.SplitOrder
