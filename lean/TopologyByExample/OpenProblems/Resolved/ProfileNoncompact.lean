/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import Mathlib.Tactic
import Mathlib.Topology.Spectral.Prespectral
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Spaces.AlmostDisjointMotion.Extend
import all TopologyByExample.OpenProblems.Resolved.MotionSpace
import all TopologyByExample.Spaces.AlmostDisjointMotion.Rigid
import all TopologyByExample.OpenProblems.Resolved.ProfileMotions
import TopologyByExample.Theorems.PrespectralHomeomorphisms

/-!
# Noncompact spaces with a countable periodic group of homeomorphisms

The construction of a rigid system with scheduled motions leaves an infinite set of points.
On this set each group element agrees, except at finitely many points, with its projection
to the first finite group. Making all subsets closed gives a base of compact open sets.
Using the common members of finitely many translates of a free ultrafilter instead makes
inversion discontinuous in the compact-open topology. Starting with the action on two
points and recording that action on new points allows a fixed-point-free homeomorphism.

The argument adapts parts of `MotionFrame` and `MotionSpace`, written by Claude Opus 5.6
(Anthropic's AI model) working under the direction of Deklan Webster.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Function Filter Topology TopologicalSpace
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Resolved.Motion

open TopologyByExample.AlmostDisjointMotion

namespace Marked

/-- An action of a finite group on a finite set. -/
structure Stage where
  G : Type
  X : Type
  group : Group G
  finG : Finite G
  finX : Finite X
  act : G →* Equiv.Perm X
  mark : G →* Equiv.Perm Bool

attribute [instance] Stage.group Stage.finG Stage.finX

/-- New points carry a Boolean coordinate with the original two-point action. -/
def marked {K : Type} [Group K] (q : K →* Equiv.Perm Bool) :
    K →* Equiv.Perm (Set K × Bool) := by
  refine .mk' (fun g ↦ Equiv.prodCongr (MulAction.toPerm g) (q g)) ?_
  intro g h
  apply Equiv.ext
  rintro ⟨A, b⟩
  change ((g * h) • A, q (g * h) b) = (g • h • A, q g (q h b))
  rw [mul_smul, map_mul]
  rfl

/-- Enlarge the finite group and its action. -/
def Stage.next (s : Stage) : Stage where
  G := s.G × Equiv.Perm s.X
  X := s.X ⊕ (Set (s.G × Equiv.Perm s.X) × Bool)
  group := inferInstance
  finG := inferInstance
  finX := inferInstance
  act := (Equiv.Perm.sumCongrHom _ _).comp ((MonoidHom.snd s.G (Equiv.Perm s.X)).prod
    (marked (s.mark.comp (MonoidHom.fst _ _))))
  mark := s.mark.comp (MonoidHom.fst _ _)

/-- The sequence of actions. -/
def st (n : ℕ) : Stage :=
  Nat.rec ⟨Equiv.Perm Bool, Bool, inferInstance, inferInstance, inferInstance, .id _, .id _⟩
    (fun _ s ↦ s.next) n

/-- The groups of the sequence. -/
abbrev Gr (n : ℕ) : Type := (st n).G

/-- The sets of the sequence. -/
abbrev Pt (n : ℕ) : Type := (st n).X

/-- The action. -/
abbrev act (n : ℕ) : Gr n →* Equiv.Perm (Pt n) := (st n).act

/-- The first component. -/
def low (n : ℕ) : Gr (n + 1) →* Gr n := MonoidHom.fst (Gr n) (Equiv.Perm (Pt n))

/-- The second component. -/
def perm (n : ℕ) : Gr (n + 1) →* Equiv.Perm (Pt n) := MonoidHom.snd (Gr n) (Equiv.Perm (Pt n))

/-- An element of the next group is given by its components. -/
def pair (n : ℕ) (g : Gr n) (σ : Equiv.Perm (Pt n)) : Gr (n + 1) :=
  show Gr n × Equiv.Perm (Pt n) from (g, σ)

/-- The old points of the next set. -/
def old (n : ℕ) (x : Pt n) : Pt (n + 1) :=
  show Pt n ⊕ (Set (Gr (n + 1)) × Bool) from .inl x

/-- The new points of the next set. -/
def new (n : ℕ) (A : Set (Gr (n + 1))) (b : Bool) : Pt (n + 1) :=
  show Pt n ⊕ (Set (Gr (n + 1)) × Bool) from .inr (A, b)

theorem low_pair (n : ℕ) (g : Gr n) (σ : Equiv.Perm (Pt n)) : low n (pair n g σ) = g := rfl

theorem perm_pair (n : ℕ) (g : Gr n) (σ : Equiv.Perm (Pt n)) : perm n (pair n g σ) = σ := rfl

theorem gr_ext {n : ℕ} {g h : Gr (n + 1)} (h1 : low n g = low n h) (h2 : perm n g = perm n h) :
    g = h := Prod.ext h1 h2

theorem act_old (n : ℕ) (g : Gr (n + 1)) (x : Pt n) :
    act (n + 1) g (old n x) = old n (perm n g x) := rfl

theorem act_new (n : ℕ) (g : Gr (n + 1)) (A : Set (Gr (n + 1))) :
    ∀ b, act (n + 1) g (new n A b) = new n (g • A) ((st (n + 1)).mark g b) := fun _ ↦ rfl

theorem old_injective (n : ℕ) : Injective (old n) := Sum.inl_injective

theorem new_eq (n : ℕ) (A B : Set (Gr (n + 1))) (a b : Bool) :
    new n A a = new n B b ↔ A = B ∧ a = b := by
  change (Sum.inr (A, a) : Pt n ⊕ (Set (Gr (n + 1)) × Bool)) = Sum.inr (B, b) ↔ _
  rw [Sum.inr.injEq, Prod.mk.injEq]

theorem old_ne_new (n : ℕ) (x : Pt n) (A : Set (Gr (n + 1))) :
    old n x ≠ new n A false :=
  Sum.inl_ne_inr

/-! ### The limit of the groups -/

/-- From the index `N` on the sequence follows the embeddings of the groups. -/
def Follows (N : ℕ) (g : ∀ n, Gr n) : Prop := ∀ n ≥ N, perm n (g (n + 1)) = act n (g n)

/-- The direct limit of the groups, represented by sequences which are compatible with the
retractions and eventually follow the embeddings. -/
def Lim : Subgroup (∀ n, Gr n) where
  carrier := {g | (∀ n, low n (g (n + 1)) = g n) ∧ ∃ N, Follows N g}
  one_mem' := ⟨fun n ↦ map_one (low n), 0, fun n _ ↦ (map_one (perm n)).trans (map_one _).symm⟩
  mul_mem' := by
    rintro g h ⟨h1, N, h2⟩ ⟨h3, M, h4⟩
    refine ⟨fun n ↦ (map_mul (low n) _ _).trans (congrArg₂ (· * ·) (h1 n) (h3 n)), max N M,
      fun n hn ↦ ((map_mul (perm n) _ _).trans (congrArg₂ (· * ·) (h2 n ?_) (h4 n ?_))).trans
        (map_mul _ _ _).symm⟩
    · exact (le_max_left _ _).trans hn
    · exact (le_max_right _ _).trans hn
  inv_mem' := by
    rintro g ⟨h1, N, h2⟩
    exact ⟨fun n ↦ (map_inv (low n) _).trans (congrArg _ (h1 n)), N, fun n hn ↦
      ((map_inv (perm n) _).trans (congrArg _ (h2 n hn))).trans (map_inv _ _).symm⟩

/-- The sequence follows the embeddings from the index `N` on. -/
def cut (N : ℕ) (g : ∀ n, Gr n) (n : ℕ) : Gr n :=
  Nat.rec (g 0) (fun n r ↦ pair n r (if n < N then perm n (g (n + 1)) else act n r)) n

theorem cut_succ (N : ℕ) (g : ∀ n, Gr n) (n : ℕ) : cut N g (n + 1) =
    pair n (cut N g n) (if n < N then perm n (g (n + 1)) else act n (cut N g n)) := rfl

theorem cut_eq {N : ℕ} {g : ∀ n, Gr n} (hg : ∀ n, low n (g (n + 1)) = g n) {n : ℕ} (hn : n ≤ N) :
    cut N g n = g n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [cut_succ, ih (Nat.le_of_succ_le hn), ite_eq_left (Nat.lt_of_succ_le hn)]
    exact gr_ext (hg n).symm rfl

theorem follows_cut (N : ℕ) (g : ∀ n, Gr n) : Follows N (cut N g) := by
  intro n hn
  rw [cut_succ, ite_eq_right hn.not_gt]
  rfl

theorem cut_mem (N : ℕ) (g : ∀ n, Gr n) : cut N g ∈ Lim := ⟨fun _ ↦ rfl, N, follows_cut N g⟩

theorem cut_mul (N : ℕ) (g h : ∀ n, Gr n) (n : ℕ) :
    cut N (g * h) n = cut N g n * cut N h n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    refine gr_ext ih ?_
    rw [map_mul, cut_succ, cut_succ, cut_succ, perm_pair, perm_pair, perm_pair]
    split_ifs
    · exact map_mul (perm n) _ _
    · rw [ih, map_mul]

theorem cut_cut {M N : ℕ} (h : M ≤ N) (g : ∀ n, Gr n) (n : ℕ) :
    cut M (cut N g) n = cut M g n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [cut_succ, cut_succ, cut_succ, ih]
    by_cases h1 : n < M
    · rw [ite_eq_left h1, ite_eq_left h1, perm_pair, ite_eq_left (h1.trans_le h)]
    · rw [ite_eq_right h1, ite_eq_right h1]

/-- The retraction onto a finite subgroup. -/
def ret (N : ℕ) : Lim →* Lim :=
  .mk' (fun g ↦ ⟨cut N g, cut_mem N g⟩) fun g h ↦ Subtype.ext (funext (cut_mul N g h))

/-- The finite subgroups. -/
def lev (N : ℕ) : Subgroup Lim where
  carrier := {g | Follows N g}
  one_mem' := fun n _ ↦ (map_one (perm n)).trans (map_one _).symm
  mul_mem' := fun h1 h2 n hn ↦
    ((map_mul (perm n) _ _).trans (congrArg₂ (· * ·) (h1 n hn) (h2 n hn))).trans
      (map_mul _ _ _).symm
  inv_mem' := fun h n hn ↦
    ((map_inv (perm n) _).trans (congrArg _ (h n hn))).trans (map_inv _ _).symm

theorem lev_mono : Monotone lev := fun _ _ h _ hg n hn ↦ hg n (h.trans hn)

theorem eq_of_lev {N : ℕ} {g h : Lim} (hg : g ∈ lev N) (hh : h ∈ lev N)
    (e : g.val N = h.val N) : g = h := by
  refine Subtype.ext (funext fun n ↦ ?_)
  rcases le_total N n with hn | hn
  · induction n, hn using Nat.le_induction with
    | base => exact e
    | succ n hn ih =>
      refine gr_ext ((g.property.1 n).trans (ih.trans (h.property.1 n).symm)) ?_
      rw [hg n hn, hh n hn, ih]
  · induction hn using Nat.decreasingInduction with
    | self => exact e
    | of_succ n hn ih => rw [← g.property.1 n, ← h.property.1 n, ih]

theorem lev_finite (N : ℕ) : (lev N : Set Lim).Finite :=
  .of_finite_image (f := fun g ↦ g.val N) (toFinite _) fun _ hg _ hh h ↦ eq_of_lev hg hh h

/-- The element of the limit given by a permutation of a set of the sequence. -/
def jump (N : ℕ) (σ : Equiv.Perm (Pt N)) (n : ℕ) : Gr n :=
  Nat.rec 1 (fun n r ↦ pair n r (if h : N = n then h ▸ σ else act n r)) n

theorem jump_succ (N : ℕ) (σ : Equiv.Perm (Pt N)) (n : ℕ) : jump N σ (n + 1) =
    pair n (jump N σ n) (if h : N = n then h ▸ σ else act n (jump N σ n)) := rfl

theorem perm_jump (N : ℕ) (σ : Equiv.Perm (Pt N)) : perm N (jump N σ (N + 1)) = σ := by
  rw [jump_succ, perm_pair, dite_eq_left rfl]

theorem jump_eq_one {N : ℕ} (σ : Equiv.Perm (Pt N)) {n : ℕ} (hn : n ≤ N) : jump N σ n = 1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [jump_succ, ih (Nat.le_of_succ_le hn), dite_eq_right (Nat.lt_of_succ_le hn).ne', map_one]
    rfl

theorem follows_jump (N : ℕ) (σ : Equiv.Perm (Pt N)) : Follows (N + 1) (jump N σ) := by
  intro n hn
  rw [jump_succ, dite_eq_right (Nat.lt_of_succ_le hn).ne]
  rfl

theorem cut_jump {M N : ℕ} (h : M ≤ N) (σ : Equiv.Perm (Pt N)) (n : ℕ) :
    cut M (jump N σ) n = 1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [cut_succ, ih]
    split_ifs with h1
    · rw [jump_eq_one σ (Nat.succ_le_of_lt (h1.trans_le h)), map_one]
      rfl
    · rw [map_one]
      rfl

/-! ### The limit of the sets -/

/-- From the index `N` on the sequence follows the embeddings of the sets. -/
def Stays (N : ℕ) (x : ∀ n, Pt n) : Prop := ∀ n ≥ N, x (n + 1) = old n (x n)

theorem Stays.mono {M N : ℕ} {x : ∀ n, Pt n} (h : Stays M x) (hMN : M ≤ N) : Stays N x :=
  fun n hn ↦ h n (hMN.trans hn)

/-- Eventually constant sequences which are eventually equal represent the same point. -/
instance limSetoid : Setoid {x : ∀ n, Pt n // ∃ N, Stays N x} where
  r x y := ∃ N, ∀ n ≥ N, x.val n = y.val n
  iseqv :=
    { refl := fun _ ↦ ⟨0, fun _ _ ↦ rfl⟩
      symm := fun ⟨N, h⟩ ↦ ⟨N, fun n hn ↦ (h n hn).symm⟩
      trans := fun ⟨N, h⟩ ⟨M, h'⟩ ↦ ⟨max N M, fun n hn ↦
        (h n ((le_max_left _ _).trans hn)).trans (h' n ((le_max_right _ _).trans hn))⟩ }

/-- The direct limit of the sets. -/
def Points : Type := Quotient limSetoid

/-- The point represented by a sequence. -/
def Points.mk (x : ∀ n, Pt n) (h : ∃ N, Stays N x) : Points := Quotient.mk _ ⟨x, h⟩

theorem stays_act {N : ℕ} {g : ∀ n, Gr n} {x : ∀ n, Pt n} (hg : Follows N g) (hx : Stays N x) :
    Stays N fun n ↦ act n (g n) (x n) := by
  intro n hn
  change act (n + 1) (g (n + 1)) (x (n + 1)) = _
  rw [hx n hn, act_old, hg n hn]

theorem exists_stays_act (g : Lim) {x : ∀ n, Pt n} (hx : ∃ N, Stays N x) :
    ∃ N, Stays N fun n ↦ act n (g.val n) (x n) := by
  obtain ⟨N, hN⟩ := hx
  obtain ⟨M, hM⟩ := g.property.2
  exact ⟨max M N, stays_act (fun n hn ↦ hM n ((le_max_left _ _).trans hn))
    (hN.mono (le_max_right _ _))⟩

instance : MulAction Lim Points where
  smul g := Quotient.map
    (fun x ↦ ⟨fun n ↦ act n (g.val n) (x.val n), exists_stays_act g x.property⟩)
    fun _ _ ⟨N, h⟩ ↦ ⟨N, fun n hn ↦ congrArg _ (h n hn)⟩
  one_smul p := by
    induction p using Quotient.ind with
    | _ x =>
      refine congrArg (Quotient.mk _) (Subtype.ext (funext fun n ↦ ?_))
      exact congrArg (fun σ : Equiv.Perm (Pt n) ↦ σ (x.val n)) (map_one (act n))
  mul_smul g h p := by
    induction p using Quotient.ind with
    | _ x =>
      refine congrArg (Quotient.mk _) (Subtype.ext (funext fun n ↦ ?_))
      exact congrArg (fun σ : Equiv.Perm (Pt n) ↦ σ (x.val n)) (map_mul (act n) _ _)

theorem smul_mk (g : Lim) (x : ∀ n, Pt n) (hx : ∃ N, Stays N x) :
    g • Points.mk x hx = .mk (fun n ↦ act n (g.val n) (x n)) (exists_stays_act g hx) := rfl

theorem mk_eq_iff {N : ℕ} {x y : ∀ n, Pt n} (hx : Stays N x) (hy : Stays N y) :
    Points.mk x ⟨N, hx⟩ = .mk y ⟨N, hy⟩ ↔ x N = y N := by
  have h1 (n : ℕ) (hn : N ≤ n) : x n = y n ↔ x N = y N := by
    induction n, hn using Nat.le_induction with
    | base => rfl
    | succ n hn ih => rw [hx n hn, hy n hn, (old_injective n).eq_iff, ih]
  constructor
  · intro h
    obtain ⟨M, hM⟩ := Quotient.exact h
    exact (h1 _ (le_max_left N M)).1 (hM _ (le_max_right N M))
  · exact fun h ↦ Quotient.sound ⟨N, fun n hn ↦ (h1 n hn).2 h⟩

/-- The point is represented by a sequence that is constant from the index `N` on. -/
def Born (N : ℕ) (p : Points) : Prop := ∃ (x : ∀ n, Pt n) (h : Stays N x), p = .mk x ⟨N, h⟩

theorem eventually_born (p : Points) : ∀ᶠ N in atTop, Born N p := by
  induction p using Quotient.ind with
  | _ x =>
    obtain ⟨x, M, hx⟩ := x
    exact (eventually_ge_atTop M).mono fun N hN ↦ ⟨x, hx.mono hN, rfl⟩

/-- The sequence given by a point of one of the sets. -/
def up (N : ℕ) (u : Pt N) (n : ℕ) : Pt n :=
  Nat.rec (if h : N = 0 then h ▸ u else false : Pt 0)
    (fun n r ↦ (if h : N = n + 1 then h ▸ u else old n r : Pt (n + 1))) n

theorem up_succ (N : ℕ) (u : Pt N) (n : ℕ) :
    up N u (n + 1) = if h : N = n + 1 then h ▸ u else old n (up N u n) := rfl

theorem up_self (N : ℕ) (u : Pt N) : up N u N = u := by
  cases N with
  | zero => rfl
  | succ n => rw [up_succ, dite_eq_left rfl]

theorem stays_up (N : ℕ) (u : Pt N) : Stays N (up N u) := by
  intro n hn
  rw [up_succ, dite_eq_right (by omega)]

instance : Countable Points := by
  choose N hN using fun p ↦ (eventually_born p).exists
  choose x hx he using hN
  refine Injective.countable (f := fun p ↦ (⟨N p, x p (N p)⟩ : Σ n, Pt n)) fun p q h ↦ ?_
  have key : ∀ (n m : ℕ) (y z : ∀ n, Pt n) (hy : Stays n y) (hz : Stays m z),
      (⟨n, y n⟩ : Σ n, Pt n) = ⟨m, z m⟩ → Points.mk y ⟨n, hy⟩ = .mk z ⟨m, hz⟩ := by
    intro n m y z hy hz h
    obtain rfl : n = m := congrArg Sigma.fst h
    exact (mk_eq_iff hy hz).2 (eq_of_heq (Sigma.mk.inj h).2)
  rw [he p, he q]
  exact key _ _ _ _ (hx p) (hx q) h

theorem mark_eq (g : Lim) (n : ℕ) : (st n).mark (g.val n) = g.val 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change (st n).mark (low n (g.val (n + 1))) = _
    rw [g.property.1, ih]

theorem exists_stabilizer (n : ℕ) (H : Subgroup Lim) (hH : H ≤ lev n)
    (h0 : H ≤ (ret 0).ker) (E : Set Points)
    (hE : E.Finite) : ∃ y ∉ E, ∀ g ∈ lev n, g • y = y ↔ g ∈ H := by
  obtain ⟨N, hnN, hN⟩ := ((eventually_ge_atTop n).and
    ((hE.eventually_all).2 fun p _ ↦ eventually_born p)).exists
  let A : Set (Gr (N + 1)) := (fun g : Lim ↦ g.val (N + 1)) '' H
  have hu := stays_up (N + 1) (new N A false)
  refine ⟨.mk _ ⟨_, hu⟩, fun hy ↦ ?_, fun g hg ↦ ?_⟩
  · obtain ⟨x, hx, h⟩ := hN _ hy
    have h1 := (mk_eq_iff hu (hx.mono N.le_succ)).1 h
    rw [up_self, hx N le_rfl] at h1
    exact old_ne_new _ _ _ h1.symm
  · have hg' : g ∈ lev (N + 1) := lev_mono (hnN.trans N.le_succ) hg
    rw [smul_mk]
    refine (mk_eq_iff (stays_act hg' hu) hu).trans ?_
    rw [up_self, act_new, new_eq]
    constructor
    · intro h
      have h1 : g.val (N + 1) • (1 : Gr (N + 1)) ∈ A :=
        h.1 ▸ smul_mem_smul_set ⟨1, H.one_mem, rfl⟩
      obtain ⟨k, hk, h2⟩ := h1
      have h3 : k.val (N + 1) = g.val (N + 1) := h2.trans (mul_one _)
      exact eq_of_lev (lev_mono (hnN.trans N.le_succ) (hH hk)) hg' h3 ▸ hk
    · intro h
      refine ⟨?_, ?_⟩
      case refine_2 =>
        rw [mark_eq]
        have e : ret 0 g = 1 := h0 h
        exact congrArg (fun u : Lim ↦ (show Equiv.Perm Bool from u.val 0) false) e
      ext v
      rw [mem_smul_set_iff_inv_smul_mem]
      constructor
      · rintro ⟨k, hk, h1⟩
        refine ⟨g * k, H.mul_mem h hk, ?_⟩
        change g.val (N + 1) * k.val (N + 1) = v
        rw [show k.val (N + 1) = (g.val (N + 1))⁻¹ * v from h1, mul_inv_cancel_left]
      · rintro ⟨k, hk, h1⟩
        refine ⟨g⁻¹ * k, H.mul_mem (H.inv_mem h) hk, ?_⟩
        change (g.val (N + 1))⁻¹ * k.val (N + 1) = _
        rw [show k.val (N + 1) = v from h1]
        rfl

theorem exists_swap (E : Set Points) (hE : E.Finite) (a : Points) (ha : a ∉ E) (b : Points)
    (hb : b ∉ E) (n : ℕ) : ∃ t : Lim, ret n t = 1 ∧ (∀ x ∈ E, t • x = x) ∧ t • a = b := by
  classical
  obtain ⟨N, ⟨hnN, ⟨x, hx, rfl⟩, ⟨y, hy, rfl⟩⟩, hN⟩ := (((eventually_ge_atTop n).and
    ((eventually_born a).and (eventually_born b))).and
      ((hE.eventually_all).2 fun p _ ↦ eventually_born p)).exists
  let σ : Equiv.Perm (Pt N) := Equiv.swap (x N) (y N)
  let t : Lim := ⟨jump N σ, fun _ ↦ rfl, N + 1, follows_jump N σ⟩
  have ht (z : ∀ n, Pt n) (hz : Stays N z) (w : ∀ n, Pt n) (hw : Stays N w)
      (h : σ (z N) = w N) : t • Points.mk z ⟨N, hz⟩ = .mk w ⟨N, hw⟩ := by
    rw [smul_mk]
    refine (mk_eq_iff (stays_act (follows_jump N σ) (hz.mono N.le_succ))
      (hw.mono N.le_succ)).2 ?_
    rw [hz N le_rfl, hw N le_rfl, act_old, perm_jump, h]
  refine ⟨t, Subtype.ext (funext (cut_jump hnN σ)), fun p hp ↦ ?_,
    ht x hx y hy (Equiv.swap_apply_left _ _)⟩
  obtain ⟨z, hz, rfl⟩ := hN p hp
  refine ht z hz z hz (Equiv.swap_apply_of_ne_of_ne (fun h ↦ ha ?_) fun h ↦ hb ?_)
  · rwa [(mk_eq_iff hx hz).2 h.symm]
  · rwa [(mk_eq_iff hy hz).2 h.symm]

/-- The original transposition has no fixed points at any stage. -/
def flip : Lim := by
  let e : ∀ n, Gr n := fun n ↦ match n with
    | 0 => Equiv.swap false true
    | _ + 1 => 1
  exact ⟨cut 0 e, cut_mem 0 e⟩

theorem flip_ne (b : Bool) : (show Equiv.Perm Bool from flip.val 0) b ≠ b := by
  change Equiv.swap false true b ≠ b
  cases b <;> simp

theorem free_stage (n : ℕ) (x : Pt n) : act n (flip.val n) x ≠ x := by
  induction n with
  | zero => exact flip_ne x
  | succ n ih =>
    change Pt n ⊕ (Set (Gr (n + 1)) × Bool) at x
    rcases x with x | ⟨A, b⟩
    · change act (n + 1) _ (old n x) ≠ old n x
      have h : Follows 0 flip := follows_cut _ _
      rw [act_old, h n (Nat.zero_le _)]
      exact fun e ↦ ih x (old_injective n e)
    · change act (n + 1) _ (new n A b) ≠ new n A b
      rw [act_new, mark_eq]
      exact fun e ↦ flip_ne b ((new_eq _ _ _ _ _).1 e).2

theorem free (x : Points) : flip • x ≠ x := by
  obtain ⟨n, y, hy, rfl⟩ := (eventually_born x).exists
  have h : Follows 0 flip := follows_cut _ _
  have hn : Follows n flip := fun j _ ↦ h j (Nat.zero_le _)
  rw [smul_mk]
  exact fun e ↦ free_stage n _ ((mk_eq_iff (stays_act hn hy) hy).1 e)

/-- A relative frame with a free permutation. -/
def frame : Schedules.Relative Lim Points where
  lev := lev
  ret := ret
  mono := lev_mono
  fin := lev_finite
  exh := fun g ↦ g.property.2
  ret_mem := fun n g ↦ follows_cut n g
  ret_eq := fun n g hg ↦ eq_of_lev (follows_cut n g) hg (cut_eq g.property.1 le_rfl)
  ret_ret := fun _ _ h g ↦ Subtype.ext (funext (cut_cut h g))
  rich := exists_stabilizer
  swap := exists_swap

end Marked

namespace Reserve

noncomputable section

open Schedules

variable {G X : Type} [Group G] [MulAction G X] {Φ : Relative G X}
  {𝒟 : Set (Set X)} {E : Set X}

/-- Extra motions fixing all points of an infinite set except possibly the endpoints. -/
structure Protected (Φ : Relative G X) (𝒟 : Set (Set X)) (E : Set X) : Prop where
  sys : Family Φ 𝒟
  inf : E.Infinite
  sparse : ∀ D ∈ 𝒟, (D ∩ E).Finite
  inv : ∀ k ∈ Φ.lev 0, ∀ x ∈ E, k • x ∈ E
  fix : ∀ g : G, {x ∈ E | g • x ≠ Φ.ret 0 g • x}.Finite
  move : ∀ C, Small 𝒟 C → ∀ a ∉ C, ∀ b ∉ C, ∃ g : G, g • a = b ∧
    (∀ x ∈ C, g • x = x) ∧ ∀ x ∈ E, x ≠ a → x ≠ b → g • x = x

def Rigid (G : Type) [Group G] [MulAction G X] (𝒟 : Set (Set X)) : Prop :=
  ∀ k : Equiv.Perm X, (∀ D ∈ 𝒟, k '' D ∈ 𝒟) → ∃ g : G, ∀ p, k p = g • p

def Reserved (P : Plan Φ) (E : Set X) : Prop :=
  ∀ x ∈ E, ∃ n y, y ∈ P.Y n ∧ (∃ k ∈ Φ.lev 0, k • y = x) ∧
    ∀ g ∈ Φ.lev (P.L n), g • x = Φ.ret 0 g • x

open Cardinal

theorem protectFamily {ι : Type} [Nonempty ι] {P : Plan Φ} {paths : Label → Set ℕ}
    (hp : ∀ r s, r ≠ s → (paths r ∩ paths s).Finite) (h₀ : (paths ∅).Infinite)
    {s : ι → Label} (hs : Injective s) (hn : ∀ α, s α ≠ ∅)
    {D : ι → Set X} (hd : ∀ α, Good P (paths (s α)) (s α) (D α)) :
    ∃ E, Protected Φ (orbitFamily G D) E ∧ Reserved P E := by
  choose y hy hf using fun n ↦ P.rich n (Φ.lev (P.L n) ⊓ (Φ.ret 0).ker)
    inf_le_left inf_le_right
  have hinj : Injective y := by
    have hne {m n : ℕ} (hmn : m < n) : y m ≠ y n := by
      intro e
      have h := P.sep m n hmn 1 (one_mem _) _ (hy m)
      rw [one_smul, e] at h
      exact h (hy n)
    intro m n e
    exact le_antisymm (le_of_not_gt fun h ↦ hne h e.symm) (le_of_not_gt fun h ↦ hne h e)
  let E := (Φ.lev 0 : Set G) • (y '' paths ∅)
  have hE : y '' paths ∅ ⊆ P.pool (paths ∅) := by
    rintro _ ⟨n, hn, rfl⟩
    exact mem_iUnion₂.2 ⟨n, hn, hy n⟩
  have hi : E.Infinite := (h₀.image hinj.injOn).mono fun x hx ↦
    ⟨1, one_mem _, x, hx, one_smul _ _⟩
  have fixed (n : ℕ) (g : G) (hg : g ∈ Φ.lev (P.L n)) (k : G) (hk : k ∈ Φ.lev 0) :
      g • k • y n = Φ.ret 0 g • k • y n := by
    let u := (Φ.ret 0 g * k)⁻¹ * (g * k)
    have hk' := Φ.mono (Nat.zero_le (P.L n)) hk
    have h1 := Φ.mono (Nat.zero_le (P.L n)) (Φ.ret_mem 0 g)
    have hu : u ∈ Φ.lev (P.L n) := mul_mem (inv_mem (mul_mem h1 hk')) (mul_mem hg hk')
    have he : Φ.ret 0 u = 1 := by
      simp only [u, map_mul, map_inv, Φ.ret_ret 0 0 le_rfl, inv_mul_cancel]
    have h := (hf n u hu).2 ⟨hu, he⟩
    rwa [show u = (Φ.ret 0 g * k)⁻¹ * (g * k) from rfl, mul_smul, inv_smul_eq_iff,
      mul_smul, mul_smul] at h
  have hact (j : ℕ) (x : X) (hx : x ∈ E) (ha : x ≠ (P.pair j).1)
      (hb : x ≠ (P.pair j).2) : P.t j • x = x := by
    obtain ⟨k, hk, _, ⟨n, -, rfl⟩, rfl⟩ := hx
    rcases le_or_gt n j with hnj | hnj
    · exact P.act n j hnj k (Φ.mono (Nat.zero_le _) hk) _ (hy n) ha hb
    · have ht := Φ.mono (P.strict.monotone hnj) (P.lev j)
      have h := fixed n _ ht k hk
      rwa [← Φ.ret_ret 0 _ (Nat.zero_le (P.L j)), P.ker, map_one, one_smul] at h
  refine ⟨E, ⟨family_system hp h₀ hs hn hd, hi, ?_, ?_, ?_, ?_⟩, ?_⟩
  · rintro _ ⟨α, k, rfl⟩
    refine ((Φ.fin 0).biUnion (fun g _ ↦ near_inter (E := y '' paths ∅) (hp _ _ (hn α))
      (hd α).near (by rw [sdiff_eq_empty.2 hE]; exact finite_empty) k g)).subset ?_
    rintro x ⟨hx, g, hg, z, hz, he⟩
    exact mem_biUnion hg ⟨hx, z, hz, he⟩
  · rintro g hg _ ⟨k, hk, x, hx, rfl⟩
    exact ⟨g * k, mul_mem hg hk, x, hx, mul_smul _ _ _⟩
  · intro g
    obtain ⟨N, hN⟩ := eventually_atTop.1 (P.exh g)
    refine ((Φ.fin 0).smul ((finite_lt_nat N).image y)).subset ?_
    rintro _ ⟨⟨k, hk, _, ⟨n, -, rfl⟩, rfl⟩, hne⟩
    exact ⟨k, hk, y n, ⟨n, lt_of_not_ge fun hn' ↦ hne (fixed n g (hN _ hn') k hk), rfl⟩, rfl⟩
  · rintro _ ⟨F, W, hF, hW, hc, rfl⟩ a ha b hb
    choose col hcol using fun α ↦ (hd α).move
    let color : Label → Bool := fun r ↦ col (invFun s r)
    have hW' : ∀ A : W, ∃ α, ∃ g : G, g • D α = A.val := fun A ↦ hc A.property
    choose α k hk using hW'
    have hWf : Finite W := hW.to_subtype
    have hm (A : W) : ∀ᶠ j in atTop, P.pair j = (a, b) →
        P.color (s (α A)) j = color (s (α A)) → ∀ y ∈ A.val, P.t j • y = y := by
      have h1 := hcol (α A) (k A) a b
      rw [show color (s (α A)) = col (α A) from congrArg col (leftInverse_invFun hs _)]
      rw [hk] at h1
      exact h1 (fun e ↦ ha (.inr ⟨_, A.property, e⟩)) (fun e ↦ hb (.inr ⟨_, A.property, e⟩))
    obtain ⟨N, hN⟩ := eventually_atTop.1 ((hF.eventually_all.2 fun x _ ↦ P.points x).and
      (eventually_all.2 hm))
    obtain ⟨j, hj, hp, hs'⟩ := P.more (range (s ∘ α)) (finite_range _) color a b N
    obtain ⟨h1, h2⟩ := hN j hj
    refine ⟨P.t j, ?_, ?_, ?_⟩
    · simpa only [hp] using P.send j
    · rintro y (hy | ⟨A, hA, hy⟩)
      · have hy' := h1 y hy
        simp only [hp] at hy'
        exact hy' (fun e ↦ ha (.inl (e ▸ hy))) (fun e ↦ hb (.inl (e ▸ hy)))
      · exact h2 ⟨A, hA⟩ hp (hs' _ ⟨⟨A, hA⟩, rfl⟩) _ hy
    · simpa only [hp] using hact j
  · rintro _ ⟨k, hk, _, ⟨n, -, rfl⟩, rfl⟩
    exact ⟨n, y n, hy n, ⟨k, hk, rfl⟩, fun g hg ↦ fixed n g hg k hk⟩

theorem foreign_perm (Φ : Relative G X) : ∃ h : Equiv.Perm X, Foreign G h := by
  classical
  obtain ⟨a, -⟩ := Φ.rich 0 ⊥ bot_le bot_le ∅ finite_empty
  obtain ⟨b, hb, -⟩ := Φ.rich 0 ⊥ bot_le bot_le _ (finite_singleton a)
  have hab : a ≠ b := fun h ↦ hb h.symm
  refine ⟨Equiv.swap a b, fun g ↦ ?_⟩
  obtain ⟨n, hn⟩ := Φ.exh g
  obtain ⟨x, hx, hs⟩ := Φ.rich n ⊥ bot_le bot_le {a, b} (toFinite _)
  by_contra! h
  have he := h x
  rw [Equiv.swap_apply_of_ne_of_ne (fun e ↦ hx (.inl e)) (fun e ↦ hx (.inr e))] at he
  have h1 := h a
  rw [Subgroup.mem_bot.1 ((hs g hn).1 he.symm), one_smul, Equiv.swap_apply_left] at h1
  exact hab h1.symm

theorem select_system [Countable X] (P : Plan Φ) (Q : Equiv.Perm X → Prop) (R : Set X → Prop)
    (hbad : ∃ k, ¬Q k)
    (hcan : ∀ (k : Equiv.Perm X), ¬Q k → ∀ r (B : Set ℕ), B.Infinite →
      ∃ D, Good P B r D ∧ (∀ g : G, k '' D ≠ g • D) ∧ R D)
    (hinv : ∀ D, R D → ∀ g : G, R (g • D)) :
    ∃ 𝒟 E, Protected Φ 𝒟 E ∧ Reserved P E ∧ (∀ D ∈ 𝒟, R D) ∧
      ∀ k : Equiv.Perm X, (∀ D ∈ 𝒟, k '' D ∈ 𝒟) → Q k := by
  let BadPerm := {h : Equiv.Perm X // ¬Q h}
  obtain ⟨k, hk⟩ := hbad
  have hb : Nonempty BadPerm := ⟨k, hk⟩
  have := Φ.countable
  let ι := continuum.{0}.ord.ToType
  have hι : #ι = 𝔠 := mk_ord_toType _
  have hI (ξ : ι) : #(Iio ξ) < 𝔠 := by
    exact (Cardinal.mk_Iio_lt ξ (by rw [hι, Ordinal.type_toType])).trans_eq hι
  have hle : #BadPerm ≤ #ι := by
    refine (mk_le_of_injective (f := fun σ : BadPerm ↦ (σ.val : X → X))
      (DFunLike.coe_injective.comp Subtype.val_injective)).trans ?_
    rw [hι, ← power_def, ← aleph0_power_aleph0]
    exact (power_le_power_right mk_le_aleph0).trans
      (power_le_power_left aleph0_ne_zero mk_le_aleph0)
  obtain ⟨e⟩ := (Cardinal.le_def _ _).1 hle
  have : Nonempty ι := hb.map e
  let h (α : ι) := (invFun e α).val
  obtain ⟨B, hB, hp⟩ := paths
  choose f hf hk hr using fun (α : ι) r ↦ hcan _ (invFun e α).property r (B r) (hB r)
  have hinj (α : ι) : Injective (f α) := by
    intro r s he
    by_contra hne
    have h1 := near_inter (hp r s hne) (hf α r).near (hf α s).near (1 : G) 1
    rw [he, one_smul, inter_self] at h1
    exact (hf α s).inf h1
  obtain ⟨s, hs, hn, hd⟩ := chooseLabels (G := G) hI h f hinj hk
  let D (α : ι) := f α (s α)
  obtain ⟨E, hE, hR⟩ := protectFamily hp (hB ∅) hs hn (fun α ↦ hf α (s α))
  refine ⟨orbitFamily G D, E, hE, hR, ?_, ?_⟩
  · rintro _ ⟨α, g, rfl⟩
    exact hinv _ (hr α (s α)) g
  intro k hpres
  by_contra hbad
  obtain ⟨α, hα⟩ := invFun_surjective e.injective (⟨k, hbad⟩ : BadPerm)
  have he : h α = k := congrArg Subtype.val hα
  obtain ⟨β, g, hg⟩ := hpres (D α) ⟨α, 1, one_smul _ _⟩
  exact hd α β g (by rw [he]; exact hg.symm)

theorem protected_system [Countable X] (Φ : Relative G X) :
    ∃ 𝒟 E, Protected Φ 𝒟 E ∧ Rigid G 𝒟 := by
  obtain ⟨P, hP⟩ := plan Φ
  let Q (k : Equiv.Perm X) := ∃ g : G, ∀ p, k p = g • p
  have hn (k : Equiv.Perm X) : ¬Q k ↔ Foreign G k := by simp [Q, Foreign]
  obtain ⟨𝒟, E, H, -, -, hr⟩ := select_system P Q (fun _ ↦ True)
    ((foreign_perm Φ).imp fun _ h ↦ (hn _).2 h) (fun k hk r _ hb ↦ by
      obtain ⟨D, hD, hf⟩ := candidate P hP r hb ((hn k).1 hk)
      exact ⟨D, hD, hf, trivial⟩) (fun _ _ _ ↦ trivial)
  exact ⟨𝒟, E, H, hr⟩

variable (H : Protected Φ 𝒟 E)
include H

theorem inter_finite {C : Set X} (hc : Small 𝒟 C) : (C ∩ E).Finite := by
  obtain ⟨F, W, hF, hW, h1, rfl⟩ := hc
  rw [union_inter_distrib_right, sUnion_eq_biUnion, iUnion₂_inter]
  exact (hF.inter_of_left _).union (hW.biUnion fun D hD ↦ H.sparse D (h1 hD))

theorem outside {C : Set X} (hc : Small 𝒟 C) : ∃ x ∉ C, x ∉ E := by
  obtain ⟨a, ha, b, hb, hab⟩ := H.sys.co _ hc
  obtain ⟨g, h0, -, hg⟩ := H.sys.move C hc a ha b hb 0
  obtain ⟨n, hn⟩ := Φ.exh g
  have hsmall := hc.union (small_of_finite _ (H.fix g))
  obtain ⟨c, h1, d, h2, h3⟩ := H.sys.co _ hsmall
  obtain ⟨w, -, hw, hwc⟩ := H.sys.move _ hsmall c h1 d h2 0
  obtain ⟨m, hm⟩ := Φ.exh w
  obtain ⟨x, -, hs⟩ := Φ.rich (max n m) ⊥ bot_le bot_le ∅ finite_empty
  have hx : x ∉ C ∪ {x ∈ E | g • x ≠ Φ.ret 0 g • x} := by
    intro e
    have hw' := Subgroup.mem_bot.1 ((hs w (Φ.mono (le_max_right n m) hm)).1 (hw x e))
    rw [hw', one_smul] at hwc
    contradiction
  refine ⟨x, fun e ↦ hx (.inl e), fun h ↦ hx (.inr ⟨h, ?_⟩)⟩
  rw [h0, one_smul]
  intro e
  rw [Subgroup.mem_bot.1 ((hs g (Φ.mono (le_max_left n m) hn)).1 e), one_smul] at hg
  contradiction

omit H

/-! ### Opening complements of small subsets of the reserve -/

variable {F : Filter X}

def Thin (E : Set X) (F : Filter X) (A : Set X) : Prop :=
  A ⊆ E ∧ Aᶜ ∈ F

theorem Thin.sub {A A' : Set X} (ha : Thin E F A) (h : A' ⊆ A) : Thin E F A' :=
  ⟨h.trans ha.1, mem_of_superset ha.2 (compl_subset_compl.2 h)⟩

theorem Thin.union {A A' : Set X} (ha : Thin E F A) (ha' : Thin E F A') :
    Thin E F (A ∪ A') :=
  ⟨union_subset ha.1 ha'.1, by rw [compl_union]; exact inter_mem ha.2 ha'.2⟩

theorem thin_empty : Thin E F ∅ := ⟨empty_subset _, by simp⟩

@[instance_reducible]
def newTopology (𝒟 : Set (Set X)) (E : Set X) (F : Filter X) : TopologicalSpace X where
  IsOpen U := ∀ x ∈ U, ∃ C A, Small 𝒟 C ∧ Thin E F A ∧ x ∉ C ∪ A ∧ (C ∪ A)ᶜ ⊆ U
  isOpen_univ _ _ :=
    ⟨∅, ∅, small_of_finite 𝒟 finite_empty, thin_empty, by simp, subset_univ _⟩
  isOpen_inter U V hU hV x hx := by
    obtain ⟨C, A, h1, h2, h3, h4⟩ := hU x hx.1
    obtain ⟨C', A', h5, h6, h7, h8⟩ := hV x hx.2
    refine ⟨C ∪ C', A ∪ A', h1.union h5, h2.union h6, ?_⟩
    rw [union_union_union_comm]
    exact ⟨fun h ↦ h.elim h3 h7, fun y hy ↦
      ⟨h4 fun h ↦ hy (.inl h), h8 fun h ↦ hy (.inr h)⟩⟩
  isOpen_sUnion 𝒰 h𝒰 x := by
    rintro ⟨U, hU, hx⟩
    obtain ⟨C, A, h1, h2, h3, h4⟩ := h𝒰 U hU x hx
    exact ⟨C, A, h1, h2, h3, h4.trans (subset_sUnion_of_mem hU)⟩

variable [t : TopologicalSpace X] (ht : t = newTopology 𝒟 E F)

include ht

theorem closed_union {C A : Set X} (hC : Small 𝒟 C) (hA : Thin E F A) : IsClosed (C ∪ A) := by
  subst ht
  exact @IsClosed.mk X (newTopology 𝒟 E F) _ fun _ hx ↦ ⟨C, A, hC, hA, hx, subset_rfl⟩

theorem closed_old {C : Set X} (hC : Small 𝒟 C) : IsClosed C := by
  simpa only [union_empty] using closed_union ht hC thin_empty

theorem closed_thin {A : Set X} (hA : Thin E F A) : IsClosed A := by
  simpa only [empty_union] using closed_union ht (small_of_finite _ finite_empty) hA

theorem cover {A : Set X} (hA : IsClosed A) {x : X} (hx : x ∉ A) :
    ∃ C L, Small 𝒟 C ∧ Thin E F L ∧ x ∉ C ∪ L ∧ A ⊆ C ∪ L := by
  subst ht
  obtain ⟨C, L, h1, h2, h3, h4⟩ := hA.isOpen_compl x hx
  exact ⟨C, L, h1, h2, h3, compl_subset_compl.1 h4⟩

theorem thin_compact {A K : Set X} (hA : Thin E F A) (hK : IsCompact K) :
    (K ∩ A).Finite := by
  classical
  have h1 : IsCompact (K ∩ A) := hK.inter_right (closed_thin ht hA)
  let U (x : X) := (A \ {x})ᶜ
  have ho (x : X) : IsOpen (U x) := (closed_thin ht (hA.sub sdiff_subset)).isOpen_compl
  obtain ⟨s, hs⟩ := h1.elim_finite_subcover U ho (fun x _ ↦ mem_iUnion.2 ⟨x, fun e ↦ e.2 rfl⟩)
  refine s.finite_toSet.subset fun x hx ↦ ?_
  obtain ⟨y, hy, he⟩ := mem_iUnion₂.1 (hs hx)
  exact (show x = y from by_contra fun e ↦ he ⟨hx.2, e⟩) ▸ hy

include H

omit ht t in
theorem finite_trace {C A D : Set X} (hc : Small 𝒟 C) (ha : Thin E F A) (hd : D ∈ 𝒟)
    {x : X} (hx : x ∈ D) (hn : x ∉ C ∪ A) : (D ∩ (C ∪ A)).Finite := by
  rw [inter_union_distrib_left]
  refine Set.Finite.union ?_ ((H.sparse D hd).subset (inter_subset_inter_right D ha.1))
  obtain ⟨F', W, hF, hW, h1, rfl⟩ := hc
  rw [inter_union_distrib_left, sUnion_eq_biUnion, inter_iUnion₂]
  refine (hF.inter_of_right D).union (hW.biUnion fun D' hD' ↦ H.sys.ad D hd D' (h1 hD') ?_)
  rintro rfl
  exact hn (.inl (.inr ⟨D, hD', hx⟩))

theorem compact {K : Set X} (hke : (K ∩ E).Finite) : IsCompact K := by
  have step (K : Set X)
      (hK : ∀ x ∈ K, ∀ C A, Small 𝒟 C → Thin E F A → x ∉ C ∪ A →
        ∀ K' ⊆ K ∩ (C ∪ A), IsCompact K') : IsCompact K := by
    rcases K.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
    · exact isCompact_empty
    refine isCompact_of_finite_subcover fun {ι} U hU hKU ↦ ?_
    classical
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hKU hx)
    obtain ⟨C, A, hC, hA, hxC, h1⟩ := cover ht (hU i).isClosed_compl (notMem_compl_iff.2 hi)
    obtain ⟨s, hs⟩ := (hK x hx C A hC hA hxC (K \ U i) fun y hy ↦
      ⟨hy.1, h1 hy.2⟩).elim_finite_subcover U hU (sdiff_subset.trans hKU)
    refine ⟨insert i s, fun y hy ↦ ?_⟩
    by_cases h2 : y ∈ U i
    · exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_self i s, h2⟩
    · obtain ⟨j, hj, h3⟩ := mem_iUnion₂.1 (hs ⟨hy, h2⟩)
      exact mem_iUnion₂.2 ⟨j, Finset.mem_insert_of_mem hj, h3⟩
  have h1 (D : Set X) (hD : D ∈ 𝒟) (K : Set X) (hK : K ⊆ D) : IsCompact K :=
    step K fun x hx C A hC hA hxC K' hK' ↦ ((finite_trace H hC hA hD (hK hx) hxC).subset
      (hK'.trans (inter_subset_inter_left (C ∪ A) hK))).isCompact
  refine step K fun x _ C A hC hA _ K' hK' ↦ ?_
  obtain ⟨F', W, hF, hW, h2, rfl⟩ := hC
  have h3 : K' = ((K' ∩ F') ∪ ⋃ D ∈ W, K' ∩ D) ∪ K' ∩ A := by
    rw [← inter_iUnion₂, ← inter_union_distrib_left, ← sUnion_eq_biUnion,
      ← inter_union_distrib_left]
    exact (inter_eq_left.2 (hK'.trans inter_subset_right)).symm
  rw [h3]
  exact ((hF.inter_of_right K').isCompact.union (hW.isCompact_biUnion fun D hD ↦
    h1 D (h2 hD) _ inter_subset_right)).union (hke.subset
      (inter_subset_inter (hK'.trans inter_subset_left) hA.1)).isCompact

theorem subset_closed {A D : Set X} (hD : D ∈ 𝒟) (hA : IsClosed A)
    (h : (D ∩ A).Infinite) : D ⊆ A := by
  intro x hx
  by_contra hxA
  obtain ⟨C, L, hc, hl, hn, hAC⟩ := cover ht hA hxA
  exact h ((finite_trace H hc hl hD hx hn).subset (inter_subset_inter_right D hAC))

theorem image_member (f : X ≃ₜ X) {D : Set X} (hD : D ∈ 𝒟) : f '' D ∈ 𝒟 := by
  have hDc := closed_old ht (small_of_mem hD)
  have hhD : IsClosed (f '' D) := f.isClosedMap D hDc
  obtain ⟨a, ha, -⟩ := H.sys.co D (small_of_mem hD)
  obtain ⟨C, A, ⟨M, W, hM, hW, h1, rfl⟩, hA, -, h2⟩ :=
    cover ht hhD (x := f a) fun ⟨b, hb, hba⟩ ↦ ha (f.injective hba ▸ hb)
  have hinf : (f '' D).Infinite := (H.sys.inf D hD).image f.injective.injOn
  have hAf := thin_compact ht hA ((compact H ht (H.sparse D hD)).image f.continuous)
  obtain ⟨D', hD', h3⟩ : ∃ D' ∈ W, (f '' D ∩ D').Infinite := by
    by_contra! hno
    refine hinf ((((hM.inter_of_right (f '' D)).union
      (hW.biUnion fun D' hD' ↦ hno D' hD')).union hAf).subset fun x hx ↦ ?_)
    rcases h2 hx with (h4 | ⟨D', hD', h4⟩) | h4
    · exact .inl (.inl ⟨hx, h4⟩)
    · exact .inl (.inr (mem_biUnion hD' ⟨hx, h4⟩))
    · exact .inr ⟨hx, h4⟩
  have h4 : D' ⊆ f '' D := subset_closed H ht (h1 hD') hhD (inter_comm _ _ ▸ h3)
  have h5 : D ⊆ f ⁻¹' D' := by
    refine subset_closed H ht hD ((closed_old ht (small_of_mem (h1 hD'))).preimage
      f.continuous) ?_
    refine Infinite.of_image f (h3.mono ?_)
    rintro _ ⟨⟨x, hx, rfl⟩, h6⟩
    exact ⟨x, ⟨hx, h6⟩, rfl⟩
  rw [(image_subset_iff.2 h5).antisymm h4]
  exact h1 hD'


def Invariant (Φ : Relative G X) (F : Filter X) : Prop :=
  ∀ g ∈ Φ.lev 0, ∀ A ∈ F, (fun x ↦ g • x) ⁻¹' A ∈ F

variable (hi : Invariant Φ F)
include hi

theorem closed_moved (g : G) {C A : Set X} (hC : Small 𝒟 C) (hA : Thin E F A) :
    IsClosed (g • (C ∪ A)) := by
  have hC' : Small 𝒟 (g • C) := by
    obtain ⟨M, W, hM, hW, h1, rfl⟩ := hC
    refine ⟨g • M, (g • ·) '' W, hM.smul_set, hW.image _, ?_, ?_⟩
    · rintro _ ⟨D, hD, rfl⟩
      exact H.sys.inv g D (h1 hD)
    · rw [smul_set_union, sUnion_image, sUnion_eq_biUnion, smul_set_iUnion₂]
  rw [smul_set_union]
  let B := g • A
  let k := Φ.ret 0 g
  have h1 : (B \ (k • A)).Finite := by
    refine ((H.fix g).smul_set (a := g)).subset ?_
    rintro _ ⟨⟨x, hx, rfl⟩, hn⟩
    exact smul_mem_smul_set ⟨hA.1 hx, fun e ↦ hn
      (show g • x ∈ k • A from ⟨x, hx, e.symm⟩)⟩
  have hk : k ∈ Φ.lev 0 := Φ.ret_mem 0 g
  have h2 : Thin E F (k • A) := by
    refine ⟨?_, mem_of_superset (hi k⁻¹ (inv_mem hk) _ hA.2) ?_⟩
    · rintro _ ⟨x, hx, rfl⟩
      exact H.inv _ hk _ (hA.1 hx)
    · exact fun x hx h ↦ hx (mem_smul_set_iff_inv_smul_mem.1 h)
  have h3 := closed_union ht (hC'.union (small_of_finite _ h1))
    (h2.sub (show B ∩ k • A ⊆ _ from inter_subset_right))
  rwa [union_assoc, sdiff_union_inter] at h3

theorem continuous_moved (g : G) : Continuous (fun x : X ↦ g • x) := by
  refine continuous_def.2 fun U hU ↦ isOpen_iff_forall_mem_open.2 fun x hx ↦ ?_
  obtain ⟨C, A, hC, hA, hn, hsub⟩ :=
    cover ht hU.isClosed_compl (x := g • x) (notMem_compl_iff.2 hx)
  refine ⟨(g⁻¹ • (C ∪ A))ᶜ, ?_, (closed_moved H ht hi g⁻¹ hC hA).isOpen_compl, ?_⟩
  · intro y hy
    change g • y ∈ U
    exact notMem_compl_iff.1 fun h ↦ hy (by
      rw [mem_smul_set_iff_inv_smul_mem, inv_inv]; exact hsub h)
  · rwa [mem_compl_iff, mem_smul_set_iff_inv_smul_mem, inv_inv]

def moved (H : Protected Φ 𝒟 E) (ht : t = newTopology 𝒟 E F) (hi : Invariant Φ F)
    (g : G) : X ≃ₜ X where
  toEquiv := MulAction.toPerm g
  continuous_toFun := continuous_moved H ht hi g
  continuous_invFun := continuous_moved H ht hi g⁻¹

omit hi in
theorem group_action (hr : Rigid G 𝒟) (f : X ≃ₜ X) : ∃ g : G, ∀ p, f p = g • p :=
  hr f.toEquiv fun _ hD ↦ image_member H ht f hD

theorem two_transitive : StronglyTwoHomogeneousSpace X := by
  refine ⟨fun x y z w hxy hzw ↦ ?_⟩
  obtain ⟨g, hg, -⟩ := H.move ∅ (small_of_finite _ finite_empty) x (notMem_empty _)
    z (notMem_empty _)
  have hy : g • y ≠ z := fun e ↦ hxy (MulAction.injective g (hg.trans e.symm))
  obtain ⟨k, hk, hf, -⟩ := H.move {z} (small_of_finite _ (finite_singleton z))
    (g • y) hy w hzw.symm
  refine ⟨moved H ht hi (k * g), ?_, ?_⟩
  · change (k * g) • x = z
    rw [mul_smul, hg, hf _ rfl]
  · exact (mul_smul k g y).trans hk

theorem slh : StronglyLocallyHomogeneousSpace X := by
  refine ⟨fun x W hW hx ↦ ?_⟩
  obtain ⟨C, A, hC, hA, hn, hsub⟩ := cover ht hW.isClosed_compl (notMem_compl_iff.2 hx)
  refine ⟨(C ∪ A)ᶜ, (closed_union ht hC hA).isOpen_compl, hn, compl_subset_comm.1 hsub,
    fun a ha b hb ↦ ?_⟩
  obtain ⟨g, hg, hf, he⟩ := H.move C hC a (fun h ↦ ha (.inl h)) b (fun h ↦ hb (.inl h))
  refine ⟨moved H ht hi g, hg, fun z hz ↦ ?_⟩
  rcases notMem_compl_iff.1 hz with h | h
  · exact hf z h
  · exact he z (hA.1 h) (fun e ↦ ha (.inr (e ▸ h))) (fun e ↦ hb (.inr (e ▸ h)))

omit hi

theorem nonempty_inter {U V : Set X} (hU : IsOpen U) (hV : IsOpen V)
    (hu : U.Nonempty) (hv : V.Nonempty) : (U ∩ V).Nonempty := by
  obtain ⟨C, A, hC, hA, -, h1⟩ := cover ht hU.isClosed_compl (notMem_compl_iff.2 hu.some_mem)
  obtain ⟨B, L, hB, hL, -, h2⟩ := cover ht hV.isClosed_compl (notMem_compl_iff.2 hv.some_mem)
  obtain ⟨x, hx, he⟩ := outside H (hC.union hB)
  exact ⟨x, notMem_compl_iff.1 (fun h ↦ (h1 h).elim (fun e ↦ hx (.inl e)) (fun e ↦ he (hA.1 e))),
    notMem_compl_iff.1 (fun h ↦ (h2 h).elim (fun e ↦ hx (.inr e)) (fun e ↦ he (hL.1 e)))⟩

theorem not_t2 : ¬T2Space X := by
  intro h
  obtain ⟨a, -, b, -, hab⟩ := H.sys.co ∅ (small_of_finite _ finite_empty)
  obtain ⟨U, V, hU, hV, ha, hb, hd⟩ := t2_separation hab
  exact (nonempty_inter H ht hU hV ⟨a, ha⟩ ⟨b, hb⟩).ne_empty (disjoint_iff_inter_eq_empty.1 hd)


theorem not_cdh [Countable X] : ¬CountableDenseHomogeneousSpace X := by
  intro h
  obtain ⟨a, -, b, -, hab⟩ := H.sys.co ∅ (small_of_finite _ finite_empty)
  have hd : Dense ({a}ᶜ : Set X) :=
    dense_iff_inter_open.2 fun U hU hu ↦ nonempty_inter H ht hU
      (closed_old ht (small_of_finite _ (finite_singleton a))).isOpen_compl hu ⟨b, hab.symm⟩
  obtain ⟨f, hf⟩ := h.out Set.univ {a}ᶜ countable_univ dense_univ (to_countable _) hd
  have h1 : a ∈ ({a}ᶜ : Set X) := hf ▸ ⟨f.symm a, mem_univ _, f.apply_symm_apply _⟩
  exact h1 rfl

theorem fixed (hr : Rigid G 𝒟)
    (hfix : ∀ g : G, ∃ x : X, g • x = x) : HomeomorphismFixedPointProperty X := by
  refine ⟨fun f ↦ ?_⟩
  obtain ⟨g, hg⟩ := group_action H ht hr f
  obtain ⟨x, hx⟩ := hfix g
  exact ⟨x, (hg x).trans hx⟩

theorem countable_group (hr : Rigid G 𝒟) : CountableHomeomorphismGroup X := by
  have := Φ.countable
  choose g hg using group_action H ht hr
  refine ⟨Injective.countable (f := g) fun f k e ↦ Homeomorph.ext fun p ↦ ?_⟩
  rw [hg f, hg k, e]

theorem periodic (hr : Rigid G 𝒟) : TorsionHomeomorphismGroup X := by
  refine ⟨fun f ↦ ?_⟩
  obtain ⟨g, hg⟩ := group_action H ht hr f
  obtain ⟨n, hn⟩ := Φ.exh g
  have hfin : Finite (Φ.lev n) := (Φ.fin n).to_subtype
  obtain ⟨m, hm, h1⟩ := (isOfFinOrder_of_finite (⟨g, hn⟩ : Φ.lev n)).exists_pow_eq_one
  refine ⟨m, hm, funext fun p ↦ ?_⟩
  have h2 : (f : X → X) = (g • ·) := funext hg
  rw [h2, smul_iterate_apply, show g ^ m = 1 from congrArg Subtype.val h1, one_smul]
  rfl

theorem prespectral (hF : F = ⊥) : PrespectralSpace X := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) (fun x U hx hU ↦ ?_)⟩
  have h : Thin E F (E \ {x}) := ⟨sdiff_subset, by simp [hF]⟩
  refine ⟨U \ (E \ {x}), ⟨hU.sdiff (closed_thin ht h), compact H ht ?_⟩,
    ⟨hx, fun e ↦ e.2 rfl⟩, sdiff_subset⟩
  exact (finite_singleton x).subset fun y hy ↦ by_contra fun e ↦ hy.1.2 ⟨hy.2, e⟩

omit H ht

omit t in
theorem split {A : Set X} (ha : A.Infinite) (u : Ultrafilter X) :
    ∃ B ⊆ A, B.Infinite ∧ Bᶜ ∈ u := by
  let f := ha.natEmbedding A
  let b (n : ℕ) := (f (2 * n)).val
  let c (n : ℕ) := (f (2 * n + 1)).val
  have hb : Injective b := fun m n e ↦ by
    have he : 2 * m = 2 * n := f.injective (Subtype.ext e)
    omega
  have hc : Injective c := fun m n e ↦ by
    have he : 2 * m + 1 = 2 * n + 1 := f.injective (Subtype.ext e)
    omega
  by_cases h : range b ∈ u
  · refine ⟨range c, range_subset_iff.2 fun _ ↦ (f _).property,
      infinite_range_of_injective hc, mem_of_superset h ?_⟩
    rintro _ ⟨m, rfl⟩ ⟨n, he⟩
    have h1 : 2 * n + 1 = 2 * m := f.injective (Subtype.ext he)
    omega
  · exact ⟨range b, range_subset_iff.2 fun _ ↦ (f _).property,
      infinite_range_of_injective hb, Ultrafilter.compl_mem_iff_notMem.2 h⟩

def Tall (F : Filter X) : Prop := ∀ A : Set X, A.Infinite → ∃ B ⊆ A, B.Infinite ∧ Bᶜ ∈ F

def averaged (Φ : Relative G X) (u : Ultrafilter X) : Filter X where
  sets := {A | ∀ k ∈ Φ.lev 0, (fun x ↦ k • x) ⁻¹' A ∈ u}
  univ_sets := fun _ _ ↦ univ_mem
  sets_of_superset h h' g hg := mem_of_superset (h g hg) (preimage_mono h')
  inter_sets h h' g hg := inter_mem (h g hg) (h' g hg)

omit t in
theorem tall_avg (Φ : Relative G X) (u : Ultrafilter X) : Tall (averaged Φ u) := by
  have step (S : Set G) (hS : S.Finite) : ∀ A : Set X, A.Infinite →
      ∃ B ⊆ A, B.Infinite ∧ ∀ k ∈ S, (fun x ↦ k • x) ⁻¹' Bᶜ ∈ u := by
    induction S, hS using Set.Finite.induction_on with
    | empty => exact fun A hA ↦ ⟨A, subset_rfl, hA, by simp⟩
    | @insert g S _ _ ih =>
      intro A hA
      obtain ⟨B, hB, hB', h⟩ := ih A hA
      obtain ⟨C, hC, hC', hc⟩ := split hB' (u.map (fun x ↦ g • x))
      refine ⟨C, hC.trans hB, hC', ?_⟩
      rintro k (rfl | hk)
      · exact hc
      · exact mem_of_superset (h k hk) (preimage_mono (compl_subset_compl.2 hC))
  exact step _ (Φ.fin 0)

omit t in
theorem filter_exists (H : Protected Φ 𝒟 E) :
    ∃ F : Filter X, F.NeBot ∧ E ∈ F ∧ F ≤ cofinite ∧ Invariant Φ F ∧ Tall F := by
  obtain ⟨u, hu⟩ := exists_ultrafilter_iff.2
    (frequently_mem_iff_neBot.1 H.inf.frequently_cofinite)
  have he : E ∈ u := le_principal_iff.1 (hu.trans inf_le_right)
  have h1 : (u : Filter X) ≤ cofinite := hu.trans inf_le_left
  refine ⟨averaged Φ u, ?_, ?_, ?_, ?_, tall_avg Φ u⟩
  · refine neBot_of_le (f := (u : Filter X)) ?_
    intro A hA
    change A ∈ u
    simpa only [one_smul, preimage_id'] using hA 1 (one_mem _)
  · exact fun k hk ↦ mem_of_superset he (fun _ h ↦ H.inv k hk _ h)
  · intro A hA k _
    apply h1
    rw [mem_cofinite, ← preimage_compl]
    exact (mem_cofinite.1 hA).preimage (MulAction.injective k).injOn
  · intro g hg A hA k hk
    have h := hA (g * k) (mul_mem hg hk)
    simpa only [mul_smul, preimage_preimage] using h

include ht in
theorem compact_finite (hF : Tall F) {K : Set X} (hk : IsCompact K) :
    (K ∩ E).Finite := by
  by_contra h
  obtain ⟨A, ha, hA, hthin⟩ := hF _ h
  have h1 : Thin E F A := ⟨ha.trans inter_subset_right, hthin⟩
  exact hA ((thin_compact ht h1 hk).subset fun x hx ↦ ⟨(ha hx).1, hx⟩)

include H ht hi

theorem displace [F.NeBot] (hE : E ∈ F) (hF : F ≤ cofinite)
    {A : Set X} (hA : Thin E F A) (hinf : A.Infinite)
    {C L : Set X} (hC : Small 𝒟 C) (hL : Thin E F L) :
    ∃ f : X ≃ₜ X, ¬MapsTo f.symm Eᶜ Aᶜ ∧
      ∀ K, K ∩ E ⊆ C → ∀ U, Uᶜ ⊆ C ∪ L → K ⊆ U → MapsTo f K U := by
  obtain ⟨y, hy, hyC⟩ := not_subset.1 (show ¬A ⊆ C from fun h ↦
    hinf ((inter_finite H hC).subset (subset_inter h hA.1)))
  obtain ⟨w, ⟨hw, hwC⟩, hw'⟩ := Filter.nonempty_of_mem
    (inter_mem (inter_mem hE (hF (inter_finite H hC).compl_mem_cofinite)) (hA.union hL).2)
  have hwC' : w ∉ C := fun h ↦ hwC ⟨h, hw⟩
  have hwy : w ≠ y := fun h ↦ hw' (.inl (h.symm ▸ hy))
  obtain ⟨z, hzC, hzE⟩ := outside H hC
  obtain ⟨g, hg, hf, he⟩ := H.move C hC w hwC' y hyC
  have hgy : g • y ∉ C := fun h ↦ hyC
    ((show y = g • y from MulAction.injective g (hf _ h).symm) ▸ h)
  have hny : y ≠ g • y := fun e ↦ hwy (MulAction.injective g (hg.trans e))
  obtain ⟨k, hk, hf', he'⟩ := H.move C hC (g • y) hgy z hzC
  let f := moved H ht hi (k * g)
  have hfy : f y = z := (mul_smul k g y).trans hk
  have hfw : f w = y := by
    change (k * g) • w = y
    rw [mul_smul, hg, he' y (hA.1 hy) hny (fun e ↦ hzE (e ▸ hA.1 hy))]
  have hfix (x : X) (hx : x ∈ C ∪ L) (hne : x ≠ y) : f x = x := by
    change (k * g) • x = x
    rw [mul_smul]
    rcases hx with hx | hx
    · rw [hf _ hx, hf' _ hx]
    have hxw : x ≠ w := fun e ↦ hw' (.inr (e ▸ hx))
    have hxe := hL.1 hx
    have h1 := he x hxe hxw hne
    rw [h1, he' x hxe (fun e ↦ hne (MulAction.injective g (h1.trans e)))
      (fun e ↦ hzE (e ▸ hxe))]
  refine ⟨f, fun h ↦ ?_, ?_⟩
  · have h1 := h (show z ∈ Eᶜ from hzE)
    rw [← hfy, f.symm_apply_apply] at h1
    exact h1 hy
  intro K hK U hU hKU x hx
  by_contra hn
  by_cases h : f x = y
  · have e := f.injective (h.trans hfw.symm)
    exact hwC' (hK ⟨e ▸ hx, hw⟩)
  · have e := f.injective (hfix (f x) (hU hn) h)
    exact hn (e.symm ▸ hKU hx)

theorem not_group [F.NeBot] (he : E ∈ F) (hu : F ≤ cofinite)
    (hF : Tall F) : ¬CompactOpenHomeoGroup X := by
  intro hc
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have hi₀ : Topology.IsInducing (Homeomorph.toContinuousMap : (X ≃ₜ X) → C(X, X)) := ⟨rfl⟩
  obtain ⟨A, ha, hA, htA⟩ := hF _ H.inf
  have hthin : Thin E F A := ⟨ha, htA⟩
  let I := {p : Set X × Set X // Small 𝒟 p.1 ∧ Thin E F p.2}
  have : Nonempty I := ⟨⟨(∅, ∅), small_of_finite _ finite_empty, thin_empty⟩⟩
  have : IsDirectedOrder I := by
    refine ⟨fun i j ↦ ⟨⟨(i.val.1 ∪ j.val.1, i.val.2 ∪ j.val.2),
      i.property.1.union j.property.1, i.property.2.union j.property.2⟩, ?_, ?_⟩⟩
    · exact ⟨subset_union_left, subset_union_left⟩
    · exact ⟨subset_union_right, subset_union_right⟩
  choose f hf hf' using fun i : I ↦ displace H ht hi he hu hthin hA i.property.1 i.property.2
  have hlim : Tendsto f atTop (𝓝 (Homeomorph.refl X)) := by
    apply hi₀.tendsto_nhds_iff.2
    refine ContinuousMap.tendsto_nhds_compactOpen.2 fun K hK U hU hKU ↦ ?_
    rcases K.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
    · exact Eventually.of_forall fun _ _ h ↦ absurd h (notMem_empty _)
    obtain ⟨C, L, hC, hL, -, hs⟩ :=
      cover ht hU.isClosed_compl (x := x) (notMem_compl_iff.2 (hKU hx))
    have h1 := compact_finite ht hF hK
    let j : I := ⟨(C ∪ (K ∩ E), L), hC.union (small_of_finite _ h1), hL⟩
    filter_upwards [eventually_ge_atTop j] with i hi'
    exact hf' i K (subset_union_right.trans hi'.1) U
      (hs.trans (union_subset_union (subset_union_left.trans hi'.1) hi'.2)) hKU
  have hlim' := hi₀.tendsto_nhds_iff.1
    ((hc.continuous_symm.tendsto (Homeomorph.refl X)).comp hlim)
  have hK : IsCompact Eᶜ := compact H ht (by simp)
  obtain ⟨i, hi'⟩ := (ContinuousMap.tendsto_nhds_compactOpen.1 hlim' Eᶜ hK Aᶜ
    (closed_thin ht hthin).isOpen_compl (fun _ hx e ↦ hx (ha e))).exists
  exact hf i hi'

omit H ht hi

def Model (X : Type) [TopologicalSpace X] (C P : Prop) : Prop :=
  StronglyTwoHomogeneousSpace X ∧ TorsionHomeomorphismGroup X ∧ ¬CompactSpace X ∧
  ¬T2Space X ∧ T1Space X ∧ CountableHomeomorphismGroup X ∧ (CompactOpenHomeoGroup X ↔ C) ∧
  (HomeomorphismFixedPointProperty X ↔ P) ∧ StronglyLocallyHomogeneousSpace X ∧
  ¬CountableDenseHomogeneousSpace X

include H ht hi in
theorem model [Countable X] {C P : Prop} (hr : Rigid G 𝒟)
    (hP : (∀ g : G, ∃ x : X, g • x = x) ↔ P)
    (hn : ¬CompactSpace X) (hc : CompactOpenHomeoGroup X ↔ C) : Model X C P := by
  refine ⟨two_transitive H ht hi, periodic H ht hr, hn, not_t2 H ht,
    ⟨fun x ↦ closed_old ht (small_of_finite _ (finite_singleton x))⟩, countable_group H ht hr, hc,
    ?_, slh H ht hi, not_cdh H ht⟩
  exact ⟨fun h ↦ hP.1 (fun g ↦ h.out (moved H ht hi g)), fun p ↦ fixed H ht hr (hP.2 p)⟩

omit t in
theorem models [Countable X] (Φ : Relative G X) (C P : Prop)
    (hP : (∀ g : G, ∃ x : X, g • x = x) ↔ P) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), Model Y C P := by
  obtain ⟨𝒟, E, H, hr⟩ := protected_system Φ
  by_cases hc : C
  · let t := newTopology 𝒟 E ⊥
    have ht : t = newTopology 𝒟 E ⊥ := rfl
    have : TorsionHomeomorphismGroup X := periodic H ht hr
    have : PrespectralSpace X := prespectral H ht rfl
    have hi : Invariant Φ ⊥ := fun _ _ _ _ ↦ by simp
    refine ⟨X, t, model H ht hi hr hP ?_ (iff_of_true compactOpen_of_prespectral_torsion hc)⟩
    intro h
    have he : Thin E ⊥ E := ⟨subset_rfl, by simp⟩
    exact H.inf (by simpa using thin_compact ht he isCompact_univ)
  obtain ⟨F, hb, he, hF, hi, htall⟩ := filter_exists H
  let t := newTopology 𝒟 E F
  have ht : t = newTopology 𝒟 E F := rfl
  refine ⟨X, t, model H ht hi hr hP ?_ (iff_of_false (not_group H ht hi he hF htall) hc)⟩
  intro h
  exact H.inf (by simpa using compact_finite ht htall isCompact_univ)

theorem with_fixed (C : Prop) : ∃ (X : Type) (_ : TopologicalSpace X), Model X C True := by
  obtain ⟨G, X, _, _, hX, ⟨Φ⟩⟩ := exists_frame
  refine models (relative Φ) C True (iff_true_intro fun g ↦ ?_)
  obtain ⟨n, hn⟩ := Φ.exh g
  obtain ⟨x, -, hx⟩ := Φ.rich n (Φ.lev n) le_rfl ∅ finite_empty
  exact ⟨x, (hx g hn).2 hn⟩

theorem without_fixed (C : Prop) : ∃ (X : Type) (_ : TopologicalSpace X), Model X C False := by
  refine models Marked.frame C False (iff_false_intro fun h ↦ ?_)
  obtain ⟨x, hx⟩ := h Marked.flip
  exact Marked.free x hx

end

open HomeomorphismProfiles

/-- **TBE-OP-6366.** Making all subsets of the reserved set closed gives a noncompact
example whose periodic homeomorphisms form a topological group. -/
public theorem op6366 : HomeomorphismProfile00101111101111001001000 := by
  obtain ⟨X, t, a, b, c, d, e, f, g, h, i, j⟩ := with_fixed True
  exact ⟨X, t, a, b, c, d, e, f, g.mpr trivial, h.mpr trivial, i, j⟩

assert_standard_axioms op6366

/-- **TBE-OP-6360.** Using a free ultrafilter makes inversion discontinuous while
preserving strong local homogeneity and the same homeomorphism group. -/
public theorem op6360 : HomeomorphismProfile00101011101111001001000 := by
  obtain ⟨X, t, a, b, c, d, e, f, g, h, i, j⟩ := with_fixed False
  exact ⟨X, t, a, b, c, d, e, f, g.mp, h.mpr trivial, i, j⟩

assert_standard_axioms op6360

/-- **TBE-OP-6363.** The transposition of the initial stage gives a fixed-point-free
homeomorphism, with the group operations continuous. -/
public theorem op6363 : HomeomorphismProfile00101111101101001001000 := by
  obtain ⟨X, t, a, b, c, d, e, f, g, h, i, j⟩ := without_fixed True
  exact ⟨X, t, a, b, c, d, e, f, g.mpr trivial, h.mp, i, j⟩

assert_standard_axioms op6363

/-- **TBE-OP-6357.** The same free permutation works when the choice of filter makes
inversion discontinuous. -/
public theorem op6357 : HomeomorphismProfile00101011101101001001000 := by
  obtain ⟨X, t, a, b, c, d, e, f, g, h, i, j⟩ := without_fixed False
  exact ⟨X, t, a, b, c, d, e, f, g.mp, h.mp, i, j⟩

assert_standard_axioms op6357

end Reserve

end TopologyByExample.OpenProblems.Resolved.Motion
