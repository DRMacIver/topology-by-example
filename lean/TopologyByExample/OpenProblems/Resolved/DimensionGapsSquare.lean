/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp0172
public import TopologyByExample.OpenProblems.Resolved.Helpers.DimensionGap
import Mathlib.Tactic

/-!
# Square tests for towers of finite graphs

Use the quotient model of the graph construction of TBE-OP-0172. A labeling
of the square whose sufficiently close labels are adjacent need not be
continuous into a finite discrete set. Compatible labelings do give a
continuous map to the adjacency quotient. If graph maps onto all finite graphs
can be arranged with this lifting property, the dimension is at least two.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology
namespace TopologyByExample.OpenProblems.Resolved.SquareTower


open Solutions.TbeOp0172 Function TopologicalSpace Metric

/-- The square used as test domain. -/
abbrev Q := Fin (1 + 1) → unitInterval

/-- A labeling by graph vertices taking nearby points to adjacent vertices. -/
def Fine (A : Graph) (g : Q → A.V) : Prop :=
  ∃ δ : ℝ, 0 < δ ∧ ∀ p q, dist p q < δ → A.adj (g p) (g q)

/-- Exact lifting of fine labelings through a finite graph map. -/
def Lifts {A B : Graph} (f : GraphEpi A B) : Prop :=
  ∀ g, Fine B g → ∃ h, Fine A h ∧ ∀ p, f (h p) = g p

/-- Lifting survives composition. -/
theorem Lifts.comp {A B C : Graph} {f : GraphEpi A B} {g : GraphEpi B C}
    (hg : Lifts g) (hf : Lifts f) : Lifts (g.comp f) := by
  intro a ha
  obtain ⟨b, hb, he⟩ := hg a ha
  obtain ⟨c, hc, hc'⟩ := hf b hb
  exact ⟨c, hc, fun p ↦ (congrArg g.f (hc' p)).trans (he p)⟩

/-- Every cover of the square can be tested with a single finite graph.
A set of points whose labels are pairwise adjacent fits into one member. -/
theorem test {k : ℕ} {U : Fin k → Set Q} (ho : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ) :
    ∃ (A : Graph) (g : Q → A.V), Fine A g ∧
      ∀ p, ∃ i, ∀ q, A.adj (g p) (g q) → q ∈ U i := by
  obtain ⟨δ, hδ, hs⟩ := lebesgue_number_lemma_of_metric isCompact_univ ho hc.ge
  obtain ⟨t, -, ht, he⟩ :=
    (isCompact_univ (X := Q)).finite_cover_balls (show 0 < δ / 6 by positivity)
  have sel (p : Q) : ∃ x : t, dist p x.val < δ / 6 := by
    obtain ⟨a, h⟩ := mem_iUnion.mp (he (mem_univ p))
    obtain ⟨ha, hp⟩ := mem_iUnion.mp h
    exact ⟨⟨a, ha⟩, hp⟩
  choose g hg using sel
  let R (x y : t) := dist x.val y.val < δ / 2
  have close (p q : Q) (h : dist p q < δ / 6) : R (g p) (g q) := by
    unfold R
    linarith [hg p, hg q, dist_triangle_left (g p).val q p,
      dist_triangle (g p).val q (g q).val, dist_comm p (g p).val, dist_comm p q]
  have conn (P : t → Prop) (hp : ∀ x y, R x y → (P x ↔ P y)) (x y : t) : P x ↔ P y := by
    have eq (a : t) : P a ↔ P (g a.val) := hp _ _ (by unfold R; linarith [hg a.val])
    have hh (a b : Q) : P (g a) → P (g b) := by
      intro ha
      have hop : IsClopen {p | P (g p)} := by
        constructor
        · rw [← isOpen_compl_iff, Metric.isOpen_iff]
          exact fun p h ↦ ⟨δ / 6, by positivity, fun q hq h' ↦
            h ((hp _ _ (close q p hq)).mp h')⟩
        · exact Metric.isOpen_iff.mpr fun p h ↦ ⟨δ / 6, by positivity, fun q hq ↦
            (hp _ _ (close q p hq)).mpr h⟩
      exact (hop.eq_univ ⟨a, ha⟩).ge (mem_univ b)
    exact (eq x).trans ((Iff.intro (hh _ _) (hh _ _)).trans (eq y).symm)
  let A : Graph := {
    V := t
    finite := ht
    nonempty := ⟨g 0⟩
    adj := R
    refl := fun x ↦ by unfold R; rw [dist_self]; positivity
    symm := fun {x y} h ↦ by unfold R; rw [dist_comm]; exact h
    conn := conn }
  refine ⟨A, g, ⟨δ / 6, by positivity, close⟩, fun p ↦ ?_⟩
  obtain ⟨i, hi⟩ := hs p (mem_univ _)
  refine ⟨i, fun q hq ↦ hi ?_⟩
  change dist (g p).val (g q).val < δ / 2 at hq
  rw [mem_ball, dist_comm]
  linarith [hg p, hg q, dist_triangle p (g p).val (g q).val,
    dist_triangle p (g q).val q, dist_comm q (g q).val]

variable (S : GraphSeq)
    (ht : ∀ {x y z : S.Point}, S.Adj x y → S.Adj y z → S.Adj x z)

/-- Compatible fine labels yield a continuous map to the quotient. -/
theorem continuous_labels (l : Q → S.Point)
    (h : ∀ n, Fine (S.obj n) fun p ↦ (l p).val n) :
    Continuous (S.q ht ∘ l) := by
  rw [continuous_iff_continuousAt]
  intro p
  apply tendsto_def.mpr
  intro U hu
  obtain ⟨V, hV, ho, hp⟩ := mem_nhds_iff.mp hu
  let W := ({l p} : Set S.Point)ᶜ ×ˢ (univ : Set S.Point) ∪
    univ ×ˢ (S.q ht ⁻¹' V)
  have hw : IsOpen W := (isClosed_singleton.isOpen_compl.prod isOpen_univ).union
    (isOpen_univ.prod (ho.preimage (S.continuous_q ht)))
  obtain ⟨n, -, hn⟩ := S.adj_stage hw (by
    intro x y hxy
    by_cases hx : x = l p
    · subst x
      exact Or.inr ⟨trivial, show S.q ht y ∈ V from
        ((S.q_eq_iff ht).mpr hxy) ▸ (show S.q ht (l p) ∈ V from hp)⟩
    exact Or.inl ⟨hx, trivial⟩) 0
  obtain ⟨δ, hδ, he⟩ := h n
  refine mem_of_superset (ball_mem_nhds p hδ) fun z hz ↦ ?_
  exact hV (((hn (l p) (l z) (he p z (by rwa [dist_comm]))).resolve_left
    (fun h' ↦ h'.1 rfl)).2)

/-- Lift a labeling at one stage to compatible fine labels on all stages. -/
theorem lift_square (h : ∀ n, Lifts (S.π (Nat.le_succ n))) {n : ℕ}
    {g : Q → (S.obj n).V} (hg : Fine (S.obj n) g) :
    ∃ l : Q → S.Point, (∀ k, Fine (S.obj k) fun p ↦ (l p).val k) ∧
      ∀ p, (l p).val n = g p := by
  let F (k : ℕ) := {f : Q → (S.obj k).V // Fine (S.obj k) f}
  have step (k : ℕ) (f : F k) :
      ∃ f' : F (k + 1), ∀ p, S.π (Nat.le_succ k) (f'.val p) = f.val p := by
    obtain ⟨a, ha, eq⟩ := h k f.val f.property
    exact ⟨⟨a, ha⟩, eq⟩
  choose succLabel hn using step
  let a (k : ℕ) (hk : n ≤ k) : F k :=
    Nat.leRec (motive := fun j _ ↦ F j) ⟨g, hg⟩ (fun {j} _ f ↦ succLabel j f) hk
  have coh {i j} (hi : n ≤ i) (hij : i ≤ j) (p : Q) :
      S.π hij ((a j (hi.trans hij)).val p) = (a i hi).val p := by
    induction j, hij using Nat.le_induction with
    | base => rw [S.self]; rfl
    | succ j hj ih =>
      have ha : a (j + 1) (by omega) = succLabel j (a j (hi.trans hj)) := Nat.leRec_succ ..
      rw [ha, S.comp hj (Nat.le_succ j), GraphEpi.comp_apply, hn, ih]
  let b (p : Q) (i : ℕ) := S.π (le_max_right n i) ((a (max n i) (le_max_left n i)).val p)
  have hb (p : Q) {i j} (hij : i ≤ j) : S.π hij (b p j) = b p i := by
    have hm := max_le_max (le_refl n) hij
    unfold b
    rw [← GraphEpi.comp_apply, ← S.comp, S.comp (le_max_right n i) hm,
      GraphEpi.comp_apply, coh (le_max_left n i) hm]
  refine ⟨fun p ↦ ⟨b p, fun {_ _} h' ↦ hb p h'⟩, fun i ↦ ?_, fun p ↦ ?_⟩
  · obtain ⟨δ, hδ, he⟩ := (a _ (le_max_left n i)).property
    exact ⟨δ, hδ, fun p q hpq ↦ (S.π (le_max_right n i)).hom (he p q hpq)⟩
  · change b p n = _
    unfold b
    rw [coh (le_refl n) (le_max_right n n)]
    simp only [a, Nat.leRec_self]

/-- A tower admitting all finite graph tests with square lifting cannot have
covering dimension at most one. -/
theorem not_dim_one (h : ∀ n, Lifts (S.π (Nat.le_succ n)))
    (all : ∀ A : Graph, ∃ n, ∃ f : GraphEpi (S.obj n) A, Lifts f) :
    ¬ CoveringDimLe 1 (S.Space ht) := by
  intro hd
  apply DimensionGap.cube_not_le 1
  intro k U ho hc
  obtain ⟨A, g, hg, small⟩ := test ho hc
  obtain ⟨n, f, hf⟩ := all A
  obtain ⟨a, ha, he⟩ := hf g hg
  obtain ⟨l, hl, he'⟩ := lift_square S h ha
  let F := S.q ht ∘ l
  have hF : Continuous F := continuous_labels S ht l hl
  let W (i : Fin k) := (F '' (U i)ᶜ)ᶜ
  have hW (i : Fin k) : IsOpen (W i) :=
    (((ho i).isClosed_compl.isCompact.image hF).isClosed).isOpen_compl
  have hcov : ⋃ i, W i = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ range F
    · obtain ⟨p, rfl⟩ := hx
      obtain ⟨i, hi⟩ := small p
      refine mem_iUnion.mpr ⟨i, ?_⟩
      rintro ⟨q, hq, hqp⟩
      have hadj := (S.q_eq_iff ht).mp (show S.q ht (l p) = S.q ht (l q) from hqp.symm) n
      rw [he', he'] at hadj
      exact hq (hi q (by rw [← he, ← he]; exact f.hom hadj))
    obtain ⟨i, -⟩ := small 0
    exact mem_iUnion.mpr ⟨i, fun ⟨p, _, hp⟩ ↦ hx ⟨p, hp⟩⟩
  obtain ⟨m, V, hv, hvc, hvn⟩ := hd k W hW hcov
  refine ⟨m, fun j ↦ F ⁻¹' V j, ?_, ?_, fun p ↦ hvn (F p)⟩
  · intro j
    obtain ⟨ho', i, hi⟩ := hv j
    exact ⟨ho'.preimage hF, i, fun p hp ↦ by_contra fun hp' ↦ hi hp ⟨p, hp', rfl⟩⟩
  · rw [← preimage_iUnion, hvc, preimage_univ]

end TopologyByExample.OpenProblems.Resolved.SquareTower
