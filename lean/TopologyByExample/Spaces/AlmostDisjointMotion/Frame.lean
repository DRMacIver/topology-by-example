/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Basic.Countable.Defs
public import Mathlib.Data.Finite.Perm
public import Mathlib.Data.Fintype.Powerset
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Basic.Finite.Prod
public import Mathlib.Basic.Finite.Sum
public import Mathlib.Algebra.Group.Action.Basic
public import Mathlib.Algebra.Group.Action.Pointwise.Set.Basic
public import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Order.Filter.AtTopBot.Basic
public import Mathlib.Algebra.Group.PUnit
import Mathlib.Order.Filter.Finite
import Mathlib.Tactic

/-!
# A locally finite group with many motions

We construct a countable group `G` which acts on a countable set `X` and which is the union of an
increasing sequence of finite subgroups `Gₙ` with retractions `ρₙ : G → Gₙ`. Every subgroup of `Gₙ`
is the stabiliser in `Gₙ` of a point outside any given finite set. Two points outside a finite set
can be interchanged by an element of the kernel of `ρₙ` that fixes the points of the finite set.

The construction starts with a trivial group and a point. Given an action of a finite group `G` on a
finite set `X` we pass to the product `G' = G × Sym(X)`. It acts on the union of `X` and the set of
all subsets of `G'`, where the points of `X` are moved by the second component. The group `G` is
embedded into `G'` by the graph of the action on `X`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Function
open scoped Pointwise

@[expose] public section

namespace TopologyByExample.AlmostDisjointMotion

/-- An increasing sequence of finite subgroups with retractions and with many stabilisers and
motions. -/
structure Frame (G X : Type) [Group G] [MulAction G X] where
  /-- The finite subgroups. -/
  lev : ℕ → Subgroup G
  /-- The retractions onto the finite subgroups. -/
  ret : ℕ → G →* G
  mono : Monotone lev
  fin : ∀ n, (lev n : Set G).Finite
  exh : ∀ g, ∃ n, g ∈ lev n
  ret_mem : ∀ n g, ret n g ∈ lev n
  ret_eq : ∀ n, ∀ g ∈ lev n, ret n g = g
  ret_ret : ∀ m n, m ≤ n → ∀ g, ret m (ret n g) = ret m g
  rich : ∀ n, ∀ H ≤ lev n, ∀ E : Set X, E.Finite → ∃ y ∉ E, ∀ g ∈ lev n, g • y = y ↔ g ∈ H
  swap : ∀ E : Set X, E.Finite → ∀ a ∉ E, ∀ b ∉ E, ∀ n,
    ∃ t, ret n t = 1 ∧ (∀ x ∈ E, t • x = x) ∧ t • a = b

/-- An action of a finite group on a finite set. -/
structure Stage where
  /-- The group. -/
  G : Type
  /-- The set. -/
  X : Type
  /-- The group structure. -/
  group : Group G
  finG : Finite G
  finX : Finite X
  /-- The action. -/
  act : G →* Equiv.Perm X

attribute [instance] Stage.group Stage.finG Stage.finX

/-- The product of the group with the symmetric group acts on the old points and on all subsets of
the product. -/
def Stage.next (s : Stage) : Stage where
  G := s.G × Equiv.Perm s.X
  X := s.X ⊕ Set (s.G × Equiv.Perm s.X)
  group := inferInstance
  finG := inferInstance
  finX := inferInstance
  act := (Equiv.Perm.sumCongrHom _ _).comp ((MonoidHom.snd s.G (Equiv.Perm s.X)).prod
    (MulAction.toPermHom (s.G × Equiv.Perm s.X) (Set (s.G × Equiv.Perm s.X))))

/-- The sequence of actions. -/
def st (n : ℕ) : Stage :=
  Nat.rec ⟨Unit, Unit, inferInstance, inferInstance, inferInstance, 1⟩ (fun _ s ↦ s.next) n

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
def old (n : ℕ) (x : Pt n) : Pt (n + 1) := show Pt n ⊕ Set (Gr (n + 1)) from .inl x

/-- The new points of the next set. -/
def new (n : ℕ) (A : Set (Gr (n + 1))) : Pt (n + 1) := show Pt n ⊕ Set (Gr (n + 1)) from .inr A

theorem low_pair (n : ℕ) (g : Gr n) (σ : Equiv.Perm (Pt n)) : low n (pair n g σ) = g := rfl

theorem perm_pair (n : ℕ) (g : Gr n) (σ : Equiv.Perm (Pt n)) : perm n (pair n g σ) = σ := rfl

theorem gr_ext {n : ℕ} {g h : Gr (n + 1)} (h1 : low n g = low n h) (h2 : perm n g = perm n h) :
    g = h := Prod.ext h1 h2

theorem act_old (n : ℕ) (g : Gr (n + 1)) (x : Pt n) :
    act (n + 1) g (old n x) = old n (perm n g x) := rfl

theorem act_new (n : ℕ) (g : Gr (n + 1)) (A : Set (Gr (n + 1))) :
    act (n + 1) g (new n A) = new n (g • A) := rfl

theorem old_injective (n : ℕ) : Injective (old n) := Sum.inl_injective

theorem new_injective (n : ℕ) : Injective (new n) := Sum.inr_injective

theorem old_ne_new (n : ℕ) (x : Pt n) (A : Set (Gr (n + 1))) : old n x ≠ new n A :=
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
  Nat.rec () (fun n r ↦ (if h : N = n + 1 then h ▸ u else old n r : Pt (n + 1))) n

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

theorem exists_stabilizer (n : ℕ) (H : Subgroup Lim) (hH : H ≤ lev n) (E : Set Points)
    (hE : E.Finite) : ∃ y ∉ E, ∀ g ∈ lev n, g • y = y ↔ g ∈ H := by
  obtain ⟨N, hnN, hN⟩ := ((eventually_ge_atTop n).and
    ((hE.eventually_all).2 fun p _ ↦ eventually_born p)).exists
  let A : Set (Gr (N + 1)) := (fun g : Lim ↦ g.val (N + 1)) '' H
  have hu := stays_up (N + 1) (new N A)
  refine ⟨.mk _ ⟨_, hu⟩, fun hy ↦ ?_, fun g hg ↦ ?_⟩
  · obtain ⟨x, hx, h⟩ := hN _ hy
    have h1 := (mk_eq_iff hu (hx.mono N.le_succ)).1 h
    rw [up_self, hx N le_rfl] at h1
    exact old_ne_new _ _ _ h1.symm
  · have hg' : g ∈ lev (N + 1) := lev_mono (hnN.trans N.le_succ) hg
    rw [smul_mk]
    refine (mk_eq_iff (stays_act hg' hu) hu).trans ?_
    rw [up_self, act_new, (new_injective N).eq_iff]
    constructor
    · intro h
      have h1 : g.val (N + 1) • (1 : Gr (N + 1)) ∈ A :=
        h ▸ smul_mem_smul_set ⟨1, H.one_mem, rfl⟩
      obtain ⟨k, hk, h2⟩ := h1
      have h3 : k.val (N + 1) = g.val (N + 1) := h2.trans (mul_one _)
      exact eq_of_lev (lev_mono (hnN.trans N.le_succ) (hH hk)) hg' h3 ▸ hk
    · intro h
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

/-- The finite subgroups, retractions, stabilisers and motions of the limit group. -/
def frame : Frame Lim Points where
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

/-- The first finite group is trivial. -/
theorem frame_ret_zero (g : Lim) : frame.ret 0 g = 1 :=
  eq_of_lev (follows_cut 0 _) (one_mem (lev 0)) (show (_ : Unit) = _ from rfl)

/-- There is an action of this kind on a countable set. -/
theorem exists_frame : ∃ (G X : Type) (_ : Group G) (_ : MulAction G X),
    Countable X ∧ Nonempty (Frame G X) :=
  ⟨Lim, Points, inferInstance, inferInstance, inferInstance, ⟨frame⟩⟩

end TopologyByExample.AlmostDisjointMotion
