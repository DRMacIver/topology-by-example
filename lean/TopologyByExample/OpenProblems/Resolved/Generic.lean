/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Data.Fintype.Sort
import Mathlib.Order.Prod.Lex.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.Order.Interval.Set.Infinite
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic.FinCases

/-!
# Generic sequences for an ultrafilter

A system is a decreasing sequence `S` of members of an ultrafilter `𝓤` on `ℕ` with
`S n ⊆ (n, ∞)`. A finite sequence is generic for `S` if each later term belongs to `S x` for each
earlier term `x`. For every set of sequences of a given length there is a system `S` such that all
generic sequences are in the set or none is.

The generic sequences considered here consist of blocks `a j, c j, b j`. For a set `F` of indices
let `sel F a c` be the sequence obtained from `a` by replacing `a j` by `c j` for `j ∈ F`. For a
relation between pairs of sequences there is a system for which it depends only on `F` whether the
relation holds between `(a, b)` and `(sel F a c, b)`. The relation `Step S Y`, which allows
replacements at indices outside `Y`, is transitive.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.Generic

/-- A decreasing sequence of members of the ultrafilter with `S n ⊆ (n, ∞)`. -/
structure Sys (𝓤 : Ultrafilter ℕ) (S : ℕ → Set ℕ) : Prop where
  mem : ∀ n, S n ∈ 𝓤
  anti : Antitone S
  lt : ∀ n, ∀ m ∈ S n, n < m

variable {𝓤 : Ultrafilter ℕ} {S S' : ℕ → Set ℕ}

theorem Sys.trans (hS : Sys 𝓤 S) {x y z : ℕ} (hy : y ∈ S x) (hz : z ∈ S y) : z ∈ S x :=
  hS.anti (hS.lt x y hy).le hz

theorem Sys.inter (hS : Sys 𝓤 S) (hS' : Sys 𝓤 S') : Sys 𝓤 fun n ↦ S n ∩ S' n where
  mem n := inter_mem (hS.mem n) (hS'.mem n)
  anti _ _ h := inter_subset_inter (hS.anti h) (hS'.anti h)
  lt n m hm := hS.lt n m hm.1

/-- There is a system for a free ultrafilter. -/
theorem exists_sys (h𝓤 : (𝓤 : Filter ℕ) ≤ cofinite) : ∃ S, Sys 𝓤 S :=
  ⟨fun n ↦ Ioi n, fun n ↦ h𝓤 (by simp [finite_Iic]), fun _ _ h ↦ Ioi_subset_Ioi h, fun _ _ h ↦ h⟩

/-- A finite intersection of systems is a system. -/
theorem exists_inter {ι : Type} [Finite ι] (h𝓤 : (𝓤 : Filter ℕ) ≤ cofinite) (S : ι → ℕ → Set ℕ)
    (hS : ∀ i, Sys 𝓤 (S i)) : ∃ S', Sys 𝓤 S' ∧ ∀ i n, S' n ⊆ S i n := by
  obtain ⟨S₀, hS₀⟩ := exists_sys h𝓤
  refine ⟨fun n ↦ S₀ n ∩ ⋂ i, S i n, ⟨fun n ↦ ?_, fun m n h ↦ ?_, fun n m hm ↦ hS₀.lt n m hm.1⟩,
    fun i n ↦ inter_subset_right.trans (iInter_subset _ i)⟩
  · exact inter_mem (hS₀.mem n) (iInter_mem.mpr fun i ↦ (hS i).mem n)
  · exact inter_subset_inter (hS₀.anti h) (iInter_mono fun i ↦ (hS i).anti h)

/-- A sequence is generic if each later term belongs to the set given by each earlier term. -/
def GenF {I : Type} [LT I] (S : ℕ → Set ℕ) (v : I → ℕ) : Prop :=
  (∀ i, v i ∈ S 0) ∧ ∀ i j, i < j → v j ∈ S (v i)

private theorem exists_homogeneous_fin (h𝓤 : (𝓤 : Filter ℕ) ≤ cofinite) (n : ℕ) :
    ∀ D : (Fin n → ℕ) → Prop, ∃ S, Sys 𝓤 S ∧
      ((∀ v, GenF S v → D v) ∨ ∀ v, GenF S v → ¬ D v) := by
  induction n with
  | zero =>
    intro D
    obtain ⟨S, hS⟩ := exists_sys h𝓤
    refine ⟨S, hS, ?_⟩
    by_cases h : D Fin.elim0
    · exact Or.inl fun v _ ↦ Subsingleton.elim Fin.elim0 v ▸ h
    · exact Or.inr fun v _ ↦ Subsingleton.elim Fin.elim0 v ▸ h
  | succ n ih =>
    intro D
    choose S hS hD using fun x : ℕ ↦ ih fun w ↦ D (Fin.cons x w)
    obtain ⟨S₀, hS₀⟩ := exists_sys h𝓤
    have key (Q : Set ℕ) (hQ : Q ∈ 𝓤) : ∃ S', Sys 𝓤 S' ∧ ∀ v : Fin (n + 1) → ℕ, GenF S' v →
        v 0 ∈ Q ∧ GenF (S (v 0)) (Fin.tail v) := by
      refine ⟨fun n ↦ S₀ n ∩ Q ∩ ⋂ m ∈ Iic n, S m n, ⟨fun n ↦ ?_, fun m n h ↦ ?_,
        fun n m hm ↦ hS₀.lt n m hm.1.1⟩, fun v hv ↦ ?_⟩
      · exact inter_mem (inter_mem (hS₀.mem n) hQ)
          ((biInter_mem (finite_Iic n)).mpr fun m _ ↦ (hS m).mem n)
      · refine inter_subset_inter (inter_subset_inter_left _ (hS₀.anti h)) ?_
        intro x hx
        refine mem_iInter₂.mpr fun i hi ↦ (hS i).anti h ?_
        exact mem_iInter₂.mp hx i (le_trans hi h)
      · have h0 (i : Fin n) := hv.2 0 i.succ (Fin.succ_pos i)
        refine ⟨(hv.1 0).1.2, fun i ↦ ?_, fun i j hij ↦ ?_⟩
        · exact (hS _).anti (Nat.zero_le _) (mem_iInter₂.mp (h0 i).2 (v 0) (mem_Iic.mpr le_rfl))
        · have h1 := hv.2 i.succ j.succ (Fin.succ_lt_succ_iff.mpr hij)
          exact mem_iInter₂.mp h1.2 (v 0) (hS₀.lt _ _ (h0 i).1.1).le
    by_cases h : {x | ∀ w, GenF (S x) w → D (Fin.cons x w)} ∈ 𝓤
    · obtain ⟨S', hS', h'⟩ := key _ h
      refine ⟨S', hS', Or.inl fun v hv ↦ ?_⟩
      have := (h' v hv).1 _ (h' v hv).2
      rwa [Fin.cons_self_tail] at this
    · obtain ⟨S', hS', h'⟩ := key _ (Ultrafilter.compl_mem_iff_notMem.mpr h)
      refine ⟨S', hS', Or.inr fun v hv ↦ ?_⟩
      have := (hD (v 0)).resolve_left (h' v hv).1 _ (h' v hv).2
      rwa [Fin.cons_self_tail] at this

/-- For every set of sequences of a given finite length there is a system for which all generic
sequences are in the set, or none is. -/
theorem exists_homogeneous {I : Type} [LinearOrder I] [Finite I]
    (h𝓤 : (𝓤 : Filter ℕ) ≤ cofinite) (D : (I → ℕ) → Prop) : ∃ S, Sys 𝓤 S ∧
      ((∀ v, GenF S v → D v) ∨ ∀ v, GenF S v → ¬ D v) := by
  have := Fintype.ofFinite I
  let e : Fin (Fintype.card I) ≃o I := Fintype.orderIsoFinOfCardEq I rfl
  obtain ⟨S, hS, h⟩ := exists_homogeneous_fin h𝓤 _ fun w ↦ D (w ∘ e.symm)
  have h1 (v : I → ℕ) (hv : GenF S v) : GenF S (v ∘ e) :=
    ⟨fun i ↦ hv.1 _, fun i j hij ↦ hv.2 _ _ (e.lt_iff_lt.mpr hij)⟩
  have h2 (v : I → ℕ) : (v ∘ e) ∘ e.symm = v := by
    ext i
    simp
  refine ⟨S, hS, h.imp (fun h v hv ↦ ?_) fun h v hv ↦ ?_⟩
  · simpa only [h2] using h _ (h1 v hv)
  · simpa only [h2] using h _ (h1 v hv)

variable {k : ℕ}

/-- Generic sequences of blocks `a j, c j, b j`. -/
structure Gen (S : ℕ → Set ℕ) (a c b : Fin k → ℕ) : Prop where
  zero : ∀ j, a j ∈ S 0
  ac : ∀ j, c j ∈ S (a j)
  cb : ∀ j, b j ∈ S (c j)
  ba : ∀ i j, i < j → a j ∈ S (b i)

theorem Gen.mono {a c b : Fin k → ℕ} (h : Gen S a c b) (hS : ∀ n, S n ⊆ S' n) : Gen S' a c b :=
  ⟨fun j ↦ hS _ (h.zero j), fun j ↦ hS _ (h.ac j), fun j ↦ hS _ (h.cb j),
    fun i j hij ↦ hS _ (h.ba i j hij)⟩

private theorem Gen.genF (hS : Sys 𝓤 S) {a c b : Fin k → ℕ} (h : Gen S a c b) :
    GenF S fun p : Fin k ×ₗ Fin 3 ↦ ![a, c, b] (ofLex p).2 (ofLex p).1 := by
  have h1 (j) (i : Fin 3) : ![a, c, b] i j = a j ∨ ![a, c, b] i j ∈ S (a j) := by
    fin_cases i
    · exact Or.inl rfl
    · exact Or.inr (h.ac j)
    · exact Or.inr (hS.trans (h.ac j) (h.cb j))
  have h2 (j) (i : Fin 3) : ![a, c, b] i j = b j ∨ b j ∈ S (![a, c, b] i j) := by
    fin_cases i
    · exact Or.inr (hS.trans (h.ac j) (h.cb j))
    · exact Or.inr (h.cb j)
    · exact Or.inl rfl
  refine ⟨fun p ↦ ?_, fun p q hpq ↦ ?_⟩
  · rcases h1 (ofLex p).1 (ofLex p).2 with h' | h'
    · dsimp only
      rw [h']
      exact h.zero _
    · exact hS.anti (Nat.zero_le _) h'
  · rcases Prod.Lex.lt_iff.mp hpq with hlt | ⟨he, hlt⟩
    · have h3 := h.ba _ _ hlt
      have h4 : ![a, c, b] (ofLex q).2 (ofLex q).1 ∈ S (b (ofLex p).1) := by
        rcases h1 (ofLex q).1 (ofLex q).2 with h' | h'
        · rwa [h']
        · exact hS.trans h3 h'
      rcases h2 (ofLex p).1 (ofLex p).2 with h' | h'
      · dsimp only
        rwa [h']
      · exact hS.trans h' h4
    · dsimp only
      rw [he]
      generalize (ofLex q).1 = j
      generalize (ofLex p).2 = x at hlt
      generalize (ofLex q).2 = y at hlt
      fin_cases x <;> fin_cases y <;> first
        | exact absurd hlt (by decide)
        | exact h.ac j
        | exact h.cb j
        | exact hS.trans (h.ac j) (h.cb j)

/-- The sequence obtained by replacing the terms with indices in `F`. -/
def sel (F : Finset (Fin k)) (a c : Fin k → ℕ) : Fin k → ℕ := fun j ↦ if j ∈ F then c j else a j

/-- For a relation between pairs of sequences there is a system for which it depends only on the
set of replaced terms whether the relation holds. -/
theorem exists_type (h𝓤 : (𝓤 : Filter ℕ) ≤ cofinite)
    (G : (Fin k → ℕ) × (Fin k → ℕ) → (Fin k → ℕ) × (Fin k → ℕ) → Prop) :
    ∃ (Φ : Finset (Fin k) → Prop) (S : ℕ → Set ℕ), Sys 𝓤 S ∧
      ∀ a c b, Gen S a c b → ∀ F, G (a, b) (sel F a c, b) ↔ Φ F := by
  choose S hS h using fun F : Finset (Fin k) ↦ exists_homogeneous (I := Fin k ×ₗ Fin 3) h𝓤
    fun v ↦ G (fun j ↦ v (toLex (j, 0)), fun j ↦ v (toLex (j, 2)))
      (sel F (fun j ↦ v (toLex (j, 0))) (fun j ↦ v (toLex (j, 1))), fun j ↦ v (toLex (j, 2)))
  obtain ⟨S', hS', hsub⟩ := exists_inter h𝓤 S hS
  refine ⟨fun F ↦ ∀ v : Fin k ×ₗ Fin 3 → ℕ, GenF (S F) v →
      G (fun j ↦ v (toLex (j, 0)), fun j ↦ v (toLex (j, 2)))
      (sel F (fun j ↦ v (toLex (j, 0))) (fun j ↦ v (toLex (j, 1))), fun j ↦ v (toLex (j, 2))),
    S', hS', fun a c b hg F ↦ ⟨fun hG ↦ ?_, fun hΦ ↦ ?_⟩⟩
  · refine (h F).resolve_right fun hcon ↦ ?_
    exact hcon _ ((hg.mono (hsub F)).genF (hS F)) hG
  · exact hΦ _ ((hg.mono (hsub F)).genF (hS F))

/-- There are generic sequences of blocks of four terms. -/
theorem exists_gen (hS : Sys 𝓤 S) (k : ℕ) : ∃ a c d b : Fin k → ℕ, Gen S a c b ∧ Gen S c d b ∧
    ∀ j, d j ∈ S (c j) := by
  choose f hf using fun n ↦ Ultrafilter.nonempty_of_mem (hS.mem n)
  obtain ⟨w, hw0, hw⟩ : ∃ w : ℕ → ℕ, w 0 = f 0 ∧ ∀ i, w (i + 1) = f (w i) :=
    ⟨fun i ↦ Nat.rec (f 0) (fun _ x ↦ f x) i, rfl, fun _ ↦ rfl⟩
  have h1 (i d : ℕ) : w (i + d + 1) ∈ S (w i) := by
    induction d with
    | zero =>
      rw [Nat.add_zero, hw]
      exact hf _
    | succ d ih =>
      refine hS.trans ih ?_
      have h := hf (w (i + d + 1))
      rwa [← hw] at h
  have h2 {i j : ℕ} (hij : i < j) : w j ∈ S (w i) := by
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt hij
    exact h1 i d
  have h3 (i : ℕ) : w i ∈ S 0 := by
    rcases i with _ | i
    · rw [hw0]
      exact hf 0
    · exact hS.anti (Nat.zero_le _) (h2 (Nat.succ_pos i))
  refine ⟨fun j ↦ w (4 * j), fun j ↦ w (4 * j + 1), fun j ↦ w (4 * j + 2), fun j ↦ w (4 * j + 3),
    ⟨fun j ↦ h3 _, fun j ↦ h2 (by omega), fun j ↦ h2 (by omega), fun i j hij ↦ h2 ?_⟩,
    ⟨fun j ↦ h3 _, fun j ↦ h2 (by omega), fun j ↦ h2 (by omega), fun i j hij ↦ h2 ?_⟩,
    fun j ↦ h2 (by omega)⟩
  · have : i.val < j.val := hij
    omega
  · have : i.val < j.val := hij
    omega

/-- If a relation allows the replacement of the terms in `F` and of the terms in `F'`, where `F` and
`F'` are disjoint, then its composition with itself allows the replacement of the terms in
`F ∪ F'`. -/
theorem exists_comp
    {G : (Fin k → ℕ) × (Fin k → ℕ) → (Fin k → ℕ) × (Fin k → ℕ) → Prop}
    {Φ : Finset (Fin k) → Prop} (hS : Sys 𝓤 S)
    (hΦ : ∀ a c b, Gen S a c b → ∀ F, G (a, b) (sel F a c, b) ↔ Φ F) {F F' : Finset (Fin k)}
    (hF : Φ F) (hF' : Φ F') (hd : Disjoint F F') :
    ∃ a c b B, Gen S a c b ∧ G (a, b) B ∧ G B (sel (F ∪ F') a c, b) := by
  obtain ⟨a, c, d, b, hacb, hcdb, hcd⟩ := exists_gen hS k
  refine ⟨a, c, b, (sel F a c, b), hacb, (hΦ a c b hacb F).mpr hF, ?_⟩
  have hg : Gen S (sel F a c) (sel F c d) b := by
    refine ⟨fun j ↦ ?_, fun j ↦ ?_, fun j ↦ ?_, fun i j hij ↦ ?_⟩ <;>
      by_cases hj : j ∈ F <;> simp only [sel, hj, ite_true, ite_false]
    · exact hcdb.zero j
    · exact hacb.zero j
    · exact hcd j
    · exact hacb.ac j
    · exact hcdb.cb j
    · exact hacb.cb j
    · exact hcdb.ba i j hij
    · exact hacb.ba i j hij
  have h := (hΦ _ _ b hg F').mpr hF'
  have he : sel F' (sel F a c) (sel F c d) = sel (F ∪ F') a c := by
    funext j
    by_cases hj : j ∈ F
    · have hj' : j ∉ F' := Finset.disjoint_left.mp hd hj
      simp [sel, hj, hj']
    · by_cases hj' : j ∈ F' <;> simp [sel, hj, hj']
  rwa [he] at h

/-- The relation between a pair of sequences and the pair obtained by a replacement of terms with
indices outside `Y`. -/
def Step (S : ℕ → Set ℕ) (Y : Finset (Fin k)) (A C : (Fin k → ℕ) × (Fin k → ℕ)) : Prop :=
  A = C ∨ ∃ a c b F, Gen S a c b ∧ Disjoint F Y ∧ A = (a, b) ∧ C = (sel F a c, b)

theorem Step.trans (hS : Sys 𝓤 S) {Y : Finset (Fin k)} {A B C : (Fin k → ℕ) × (Fin k → ℕ)}
    (h : Step S Y A B) (h' : Step S Y B C) : Step S Y A C := by
  rcases h with rfl | ⟨a, c, b, F, hg, hF, rfl, rfl⟩
  · exact h'
  rcases h' with rfl | ⟨a', c', b', F', hg', hF', he, rfl⟩
  · exact Or.inr ⟨a, c, b, F, hg, hF, rfl, rfl⟩
  obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
  refine Or.inr ⟨a, sel F' c c', b, F ∪ F', ⟨hg.zero, fun j ↦ ?_, fun j ↦ ?_, hg.ba⟩,
    Finset.disjoint_union_left.mpr ⟨hF, hF'⟩, rfl, Prod.ext ?_ rfl⟩
  · by_cases hj' : j ∈ F'
    · have h1 := hg'.ac j
      by_cases hj : j ∈ F
      · simp only [sel, hj, hj', ite_true] at h1 ⊢
        exact hS.trans (hg.ac j) h1
      · simpa only [sel, hj, hj', ite_true, ite_false] using h1
    · simpa only [sel, hj', ite_false] using hg.ac j
  · by_cases hj' : j ∈ F'
    · simpa only [sel, hj', ite_true] using hg'.cb j
    · simpa only [sel, hj', ite_false] using hg.cb j
  · funext j
    by_cases hj : j ∈ F <;> by_cases hj' : j ∈ F' <;> simp [sel, hj, hj']

/-- The terms at which the sequence is changed by a replacement. -/
theorem Gen.ne_iff (hS : Sys 𝓤 S) {a c b : Fin k → ℕ} (h : Gen S a c b) (F : Finset (Fin k))
    (j : Fin k) : a j ≠ sel F a c j ↔ j ∈ F := by
  by_cases hj : j ∈ F
  · simp only [sel, hj, ite_true, iff_true]
    exact (hS.lt _ _ (h.ac j)).ne
  · simp [sel, hj]

end TopologyByExample.OpenProblems.Resolved.Generic
