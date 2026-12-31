/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.SourceVariants
public import TopologyByExample.Theorems.DiamondLadders
import TopologyByExample.Theorems.SparseTwin059
import TopologyByExample.Operators.Sum

/-!
# A Dowker product and a Dowker square under diamond

We build two locally countable Hausdorff topologies on the first uncountable
ordinal. In each one, countably many unbounded sets have a common closure
point. In each product, any two sets meeting every final square have
intersecting closures. In the mixed product the diagonal admits a rank
function with closed, unbounded upper levels.

The diamond construction uses the idea of interleaving ladders from
Evgenii Pavlov's Dowker space in `SetTheoryMultiPart04`. Here a stage either
works on one topology alone, or works simultaneously on both. In the latter
case disjoint trimming keeps the ranks of the common part under control.

A. Bešlagić first obtained such spaces from diamond in "A Dowker product"
(Trans. Amer. Math. Soc. 292, 1985).

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Function Order Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.OpenProblems.Resolved.MixedDowker

open OrdinalCombinatorics

noncomputable section

private abbrev Ω := OrdinalCombinatorics.OmegaOne
private abbrev Tag := ℕ × Option Bool
private abbrev Pairs := Set (Ω × Ω)

private theorem omega_cof : Order.cof Ω ≠ ℵ₀ := by
  have h : Order.cof Ω = ℵ₁ := by
    simpa only [Nat.cast_zero, zero_add] using RudinDowker.cof_index (n := 0)
  exact h.symm ▸ Cardinal.aleph0_lt_aleph_one.ne'

private theorem countable_initial (β : Ω) : (Iic β).Countable := by
  rw [← insert_Iio]
  exact (to_countable (Iio β)).insert _

/-- A set of pairs meeting every final square. -/
private def Large (S : Pairs) : Prop :=
  ∀ β : Ω, ∃ p ∈ S, β < p.1 ∧ β < p.2

private abbrev Code := Tag ⊕ (ℕ × Ω × Ω)

private def code : Code ↪ Ω := by
  have hω : #(Ω) = ℵ₁ := by
    simpa only [Nat.cast_zero, zero_add] using RudinDowker.cardinal_index (n := 0)
  have h : ℵ₀ ≤ ℵ₁ := Cardinal.aleph0_lt_aleph_one.le
  have ht : #(Tag) ≤ ℵ₁ := Cardinal.mk_le_aleph0.trans h
  refine Classical.choice ((Cardinal.le_def _ _).mp ?_)
  unfold Code
  have hp : #(ℕ × Ω × Ω) = ℵ₁ := by
    simp only [Cardinal.mk_prod, Cardinal.lift_id, hω, Cardinal.mk_nat,
      Cardinal.mul_eq_self h, Cardinal.aleph0_mul_eq h]
  rw [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id, hp, hω, Cardinal.add_eq_right h ht]

private def tag (d : DiamondSequence) (a : Ω) : Tag :=
  Classical.epsilon fun t => code (.inl t) ∈ d.guess a

private def rank (d : DiamondSequence) (a : Ω) := (tag d a).1

private def guess (d : DiamondSequence) (a : Ω) (j : ℕ) : Pairs :=
  {p | p.1 < a ∧ p.2 < a ∧ code (.inr (j, p)) ∈ d.guess a}

private def Reaches (a : Ω) (S : Pairs) : Prop :=
  ∀ β < a, ∃ p ∈ S, β < p.1 ∧ β < p.2

private theorem predict (d : DiamondSequence) (t : Tag) (S : ℕ → Pairs)
    (hs : ∀ j, Large (S j)) (b : Ω) :
    ∃ a : Ω, b < a ∧ IsSuccLimit a ∧ tag d a = t ∧
      ∀ j, guess d a j ⊆ S j ∧ Reaches a (guess d a j) := by
  let C : Set Code := {Sum.inl t} ∪ {u | ∃ j, ∃ p ∈ S j, u = .inr (j, p)}
  choose p hp hleft hright using fun j β => hs j β
  have bounds (β : Ω) : ∃ γ : Ω, ∀ j, (p j β).1 < γ ∧ (p j β).2 < γ ∧
      code (.inr (j, p j β)) < γ := by
    let f (j : ℕ) := max (max (p j β).1 (p j β).2) (code (.inr (j, p j β)))
    obtain ⟨γ, hγ⟩ := exists_bound_of_countable (countable_range f)
    refine ⟨γ, fun j => ?_⟩
    have h : f j < γ := hγ (mem_range_self j)
    simpa only [f, max_lt_iff, and_assoc] using h
  choose g hg using bounds
  have hc : IsClub {a : Ω | ∀ β < a, g β < a} :=
    IsClub.diag omega_cof fun β => isClub_Ioi (g β)
  obtain ⟨a, ha, hl, hba, hg'⟩ := d.stationary (code '' C)
    (isClub_limitStages.inter omega_cof
      ((isClub_Ioi (max b (code (.inl t)))).inter omega_cof hc))
  have hlt : max b (code (.inl t)) < a := hba
  have hmem (u : Code) : code u ∈ d.guess a ↔ u ∈ C ∧ code u < a := by
    rw [ha]
    simp only [mem_inter_iff, code.injective.mem_set_image, mem_Iio]
  refine ⟨a, (max_lt_iff.mp hlt).1, hl, ?_, ?_⟩
  · have he : code (.inl (tag d a)) ∈ d.guess a :=
      Classical.epsilon_spec (p := fun s => code (.inl s) ∈ d.guess a)
        ⟨t, (hmem _).mpr ⟨Or.inl rfl, (max_lt_iff.mp hlt).2⟩⟩
    rcases ((hmem _).mp he).1 with h | ⟨j, q, _, h⟩
    · exact Sum.inl.inj h
    · contradiction
  intro j
  constructor
  · rintro r ⟨_, _, h⟩
    rcases ((hmem _).mp h).1 with h | ⟨k, s, hs, he⟩
    · cases h
    · cases he
      exact hs
  · intro β hβ
    obtain ⟨h₁, h₂, h₃⟩ := hg β j
    have he := hg' β hβ
    exact ⟨p j β, ⟨h₁.trans he, h₂.trans he, (hmem _).mpr
      ⟨Or.inr ⟨j, p j β, hp j β, rfl⟩, h₃.trans he⟩⟩, hleft j β, hright j β⟩

private theorem rank_large (d : DiamondSequence) (n : ℕ) (b : Ω) :
    ∃ a, b < a ∧ rank d a = n := by
  have hu : Large univ := by
    intro β
    obtain ⟨γ, hγ⟩ := exists_gt β
    exact ⟨(γ, γ), trivial, hγ, hγ⟩
  obtain ⟨a, hba, _, ha, _⟩ := predict d (n, none) (fun _ => univ) (fun _ => hu) b
  exact ⟨a, hba, congrArg Prod.fst ha⟩

private def Active (d : DiamondSequence) (a : Ω) : Prop :=
  IsSuccLimit a ∧ (∀ j, Reaches a (guess d a j)) ∧
    ((tag d a).2 = none → ∀ j x, (x, x) ∈ guess d a j → rank d x ≤ rank d a)

private structure Plan (d : DiamondSequence) (a : Ω) where
  cut : ℕ → Ω
  pair : ℕ → Ω × Ω
  member : ∀ n, pair n ∈ guess d a n.unpair.1
  lower : ∀ n, cut n < (pair n).1 ∧ cut n < (pair n).2
  ordered : ∀ n m, n < m → (pair n).1 ≤ cut m ∧ (pair n).2 ≤ cut m
  high : ∀ β < a, ∃ k, ∀ n ≥ k, β < cut n

private def plan {d : DiamondSequence} {a : Ω} (h : Active d a) : Plan d a := by
  let L : OrdinalCombinatorics.Ladder a := Classical.choice (exists_ladder ⟨a, h.1⟩)
  choose p hp h₁ h₂ using fun n : ℕ => fun β : Iio a => h.2.1 n.unpair.1 β.val β.property
  let c : ℕ → Iio a :=
    Nat.rec ⟨L.point 0, L.below 0⟩ fun n z =>
      ⟨max (max (p n z).1 (p n z).2) (L.point (n + 1)),
        max_lt (max_lt (hp n z).1 (hp n z).2.1) (L.below _)⟩
  have hmax (n : ℕ) : (c (n + 1)).val =
      max (max (p n (c n)).1 (p n (c n)).2) (L.point (n + 1)) := rfl
  have hstep (n : ℕ) : max (p n (c n)).1 (p n (c n)).2 ≤ (c (n + 1)).val := by
    rw [hmax]
    exact le_max_left _ _
  have hmono : StrictMono fun n => (c n).val := strictMono_nat_of_lt_succ fun n =>
    (h₁ n (c n)).trans_le ((le_max_left _ _).trans (hstep n))
  have hl (n : ℕ) : L.point n ≤ (c n).val := by
    cases n with
    | zero => exact le_rfl
    | succ n => rw [hmax]; exact le_max_right _ _
  refine ⟨fun n => (c n).val, fun n => p n (c n), fun n => hp n _,
    fun n => ⟨h₁ n _, h₂ n _⟩, ?_, ?_⟩
  · intro n m hnm
    exact max_le_iff.mp ((hstep n).trans (hmono.monotone hnm))
  · intro β hβ
    obtain ⟨k, hk⟩ := L.cofinal β hβ
    exact ⟨k, fun n hn => hk.trans_le ((hl k).trans (hmono.monotone hn))⟩

private def entry (p : Ω × Ω) (j : Bool) := if j then p.2 else p.1

private def trim (p : Ω × Ω) (c : Ω) (j : Bool) : Ω :=
  if entry p (!j) < entry p j then entry p (!j) else c

private def link {d : DiamondSequence} {a : Ω} (h : Active d a) (n : ℕ) (j : Bool) :
    Ω × Ω :=
  let p := (plan h).pair n
  (entry p j, trim p ((plan h).cut n) j)

/-- Each pair consists of an earlier point and the cutoff used to trim
its neighbourhood. In a single colour stage, that colour receives both
points. At a mixed stage each colour receives its own point. -/
private def links (d : DiamondSequence) (b : Bool) (a : Ω) (n : ℕ) : Set (Ω × Ω) :=
  {p | ∃ h : Active d a, ∃ j : Bool,
    ((tag d a).2 = some b ∨ ((tag d a).2 = none ∧ j = b)) ∧ p = link h n j}

private theorem link_bounds {d : DiamondSequence} {a : Ω} (h : Active d a) (n : ℕ)
    (j : Bool) : (plan h).cut n ≤ (link h n j).2 ∧
      (link h n j).2 < (link h n j).1 ∧ (link h n j).1 < a := by
  have lo := (plan h).lower n
  have hi := (plan h).member n
  have hl (k : Bool) : (plan h).cut n < entry ((plan h).pair n) k := by
    cases k
    · exact lo.1
    · exact lo.2
  have hu : entry ((plan h).pair n) j < a := by
    cases j
    · exact hi.1
    · exact hi.2.1
  simp only [link, trim]
  split
  · exact ⟨(hl _).le, by assumption, hu⟩
  · exact ⟨le_rfl, hl _, hu⟩

private theorem finite_links (d : DiamondSequence) (b : Bool) (a : Ω) (n : ℕ) :
    (links d b a n).Finite := by
  by_cases h : Active d a
  · refine (finite_range (link h n)).subset ?_
    rintro _ ⟨_, j, _, rfl⟩
    exact ⟨j, rfl⟩
  · exact finite_empty.subset fun _ hp => (h hp.choose).elim

private theorem high_links (d : DiamondSequence) (b : Bool) {β a : Ω} (h : β < a) :
    ∃ k, ∀ n ≥ k, ∀ p ∈ links d b a n, β < p.2 := by
  by_cases ha : Active d a
  · obtain ⟨k, hk⟩ := (plan ha).high β h
    refine ⟨k, ?_⟩
    rintro n hn _ ⟨_, j, _, rfl⟩
    exact (hk n hn).trans_le (link_bounds ha n j).1
  · exact ⟨0, fun _ _ _ hp => (ha hp.choose).elim⟩

private theorem link_before {d : DiamondSequence} {b : Bool} {a : Ω} {n : ℕ}
    {p : Ω × Ω} (h : p ∈ links d b a n) : p.2 < p.1 ∧ p.1 < a := by
  obtain ⟨ha, j, _, rfl⟩ := h
  exact (link_bounds ha n j).2

private theorem ordered_links {d : DiamondSequence} {a : Ω} {n m : ℕ} (ha : Active d a)
    (j l : Bool) (h : n < m) : (link ha n j).1 ≤ (link ha m l).2 := by
  apply le_trans _ (link_bounds ha m l).1
  cases j
  · exact ((plan ha).ordered n m h).1
  · exact ((plan ha).ordered n m h).2

private theorem coincident_links {d : DiamondSequence} {a : Ω} {n m : ℕ}
    {p q : Ω × Ω} (hp : p ∈ links d false a n) (hq : q ∈ links d true a m)
    (h₁ : p.2 < q.1) (h₂ : q.2 < p.1) : p.1 = q.1 ∧ rank d p.1 ≤ rank d a := by
  obtain ⟨ha, j, hj, rfl⟩ := hp
  obtain ⟨_, l, hl, rfl⟩ := hq
  have he : n = m := le_antisymm
    (le_of_not_gt fun h => h₁.not_ge (ordered_links ha l j h))
    (le_of_not_gt fun h => h₂.not_ge (ordered_links ha j l h))
  subst m
  rcases hj with hj | ⟨hj, rfl⟩
  · rcases hl with ht | ⟨ht, _⟩ <;> simp [hj] at ht
  rcases hl with ht | ⟨_, rfl⟩
  · simp [hj] at ht
  let r := (plan ha).pair n
  have hr : r.1 = r.2 := by
    rcases lt_trichotomy r.1 r.2 with h | h | h
    · change trim r _ true < r.1 at h₂
      simp [trim, entry, h] at h₂
    · exact h
    · change trim r _ false < r.2 at h₁
      simp [trim, entry, h] at h₁
  have hmem : (r.1, r.1) ∈ guess d a n.unpair.1 := by
    rw [show (r.1, r.1) = r from Prod.ext rfl hr]
    exact (plan ha).member n
  exact ⟨hr, ha.2.2 hj _ _ hmem⟩

private theorem realize (d : DiamondSequence) (m : Option Bool) (S : ℕ → Pairs)
    (h : ∀ j, Large (S j))
    (k : ℕ) (hk : m = none → ∀ j x, (x, x) ∈ S j → rank d x ≤ k) :
    ∃ a : Ω, ∀ j N : ℕ, ∃ n ≥ N,
      ∃ p ∈ links d (m.getD false) a n, ∃ q ∈ links d (m.getD true) a n,
        (p.1, q.1) ∈ S j := by
  obtain ⟨a, _, ha, ht, hs⟩ := predict d (k, m) S h (Classical.arbitrary Ω)
  have hact : Active d a := by
    refine ⟨ha, fun j => (hs j).2, ?_⟩
    intro e j x hx
    rw [show rank d a = k from congrArg Prod.fst ht]
    rw [ht] at e
    exact hk e j x ((hs j).1 hx)
  refine ⟨a, fun j N => ?_⟩
  let n := Nat.pair j N
  refine ⟨n, Nat.right_le_pair _ _, link hact n false, ⟨hact, false, ?_, rfl⟩,
    link hact n true, ⟨hact, true, ?_, rfl⟩, ?_⟩
  · rw [ht]
    cases m <;> simp
  · rw [ht]
    cases m <;> simp
  · have hmem := (plan hact).member n
    rw [show n.unpair.1 = j by simp [n]] at hmem
    exact (hs j).1 hmem

/-! ## The two topologies -/

private def basic (d : DiamondSequence) (b : Bool) (a : Ω) (k : ℕ) : Set Ω :=
  insert a {x | ∃ n ≥ k, ∃ p, ∃ _h : p ∈ links d b a n,
    p.2 < x ∧ x ∈ basic d b p.1 0}
termination_by a
decreasing_by exact (link_before _h).2

private theorem basic_self (d : DiamondSequence) (b : Bool) (a : Ω) (k : ℕ) :
    a ∈ basic d b a k := by rw [basic]; exact mem_insert _ _

private theorem basic_anti (d : DiamondSequence) (b : Bool) (a : Ω) :
    Antitone (basic d b a) := by
  intro k l h x hx
  rw [basic] at hx ⊢
  rcases hx with rfl | ⟨n, hn, hp⟩
  · exact Or.inl rfl
  · exact Or.inr ⟨n, h.trans hn, hp⟩

private theorem basic_before (d : DiamondSequence) (b : Bool) (a : Ω) (k : ℕ) :
    basic d b a k ⊆ Iic a := by
  induction a using WellFoundedLT.induction generalizing k with
  | ind a ih =>
    rw [basic]
    rintro x (rfl | ⟨_, _, p, hp, _, hx⟩)
    · exact mem_Iic.mpr le_rfl
    · have h := (link_before hp).2
      exact le_trans (ih p.1 h 0 hx) h.le

private theorem basic_above (d : DiamondSequence) (b : Bool) {β a : Ω} (h : β < a) :
    ∃ k, basic d b a k ⊆ Ioi β := by
  obtain ⟨k, hk⟩ := high_links d b h
  refine ⟨k, ?_⟩
  rw [basic]
  rintro x (rfl | ⟨n, hn, p, hp, hx, _⟩)
  · exact h
  · exact (hk n hn p hp).trans hx

private theorem basic_inside (d : DiamondSequence) (b : Bool) (a : Ω) (k : ℕ)
    {x : Ω} (hx : x ∈ basic d b a k) : ∃ l, basic d b x l ⊆ basic d b a k := by
  induction a using WellFoundedLT.induction generalizing k with
  | ind a ih =>
    rw [basic] at hx
    rcases hx with rfl | ⟨n, hn, p, hp, hc, hx⟩
    · exact ⟨k, Subset.rfl⟩
    obtain ⟨l, hl⟩ := ih p.1 (link_before hp).2 0 hx
    obtain ⟨r, hr⟩ := basic_above d b hc
    refine ⟨max l r, fun y hy => ?_⟩
    rw [basic]
    exact Or.inr ⟨n, hn, p, hp, hr (basic_anti d b x (le_max_right _ _) hy),
      hl (basic_anti d b x (le_max_left _ _) hy)⟩

private theorem common_rank (d : DiamondSequence) (a x : Ω)
    (hl : x ∈ basic d false a 0) (hr : x ∈ basic d true a 0) :
    rank d x ≤ rank d a := by
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    rw [basic] at hl hr
    rcases hl with rfl | ⟨n, _, p, hp, hx, hx'⟩
    · exact le_rfl
    rcases hr with rfl | ⟨m, _, q, hq, hy, hy'⟩
    · exact le_rfl
    have hxp : x ≤ p.1 := basic_before _ _ _ _ hx'
    have hxq : x ≤ q.1 := basic_before _ _ _ _ hy'
    obtain ⟨he, hrank⟩ := coincident_links hp hq (hx.trans_le hxq) (hy.trans_le hxp)
    rw [← he] at hy'
    exact (ih p.1 (link_before hp).2 hx' hy').trans hrank

private structure Point (d : DiamondSequence) (b : Bool) where
  val : Ω

variable {d : DiamondSequence} {b c : Bool}

private def patch (z : Point d b) (k : ℕ) : Set (Point d b) :=
  Point.val ⁻¹' basic d b z.val k

private theorem patch_self (z : Point d b) (k : ℕ) : z ∈ patch z k :=
  basic_self d b z.val k

private instance : TopologicalSpace (Point d b) where
  IsOpen U := ∀ z ∈ U, ∃ k, patch z k ⊆ U
  isOpen_univ := fun _ _ => ⟨0, subset_univ _⟩
  isOpen_inter U V hu hv z hz := by
    obtain ⟨i, hi⟩ := hu z hz.1
    obtain ⟨j, hj⟩ := hv z hz.2
    exact ⟨max i j, fun _ h => ⟨hi (basic_anti d b z.val (le_max_left i j) h),
      hj (basic_anti d b z.val (le_max_right i j) h)⟩⟩
  isOpen_sUnion S hs z hz := by
    obtain ⟨U, hu, hzu⟩ := hz
    obtain ⟨k, hk⟩ := hs U hu z hzu
    exact ⟨k, hk.trans (subset_sUnion_of_mem hu)⟩

private theorem open_patch (z : Point d b) (k : ℕ) : IsOpen (patch z k) := by
  intro x hx
  obtain ⟨l, hl⟩ := basic_inside d b z.val k (x := x.val) hx
  exact ⟨l, preimage_mono hl⟩

private def initial (d : DiamondSequence) (b : Bool) (β : Ω) : Set (Point d b) :=
  {z | z.val ≤ β}

private theorem clopen_initial (d : DiamondSequence) (b : Bool) (β : Ω) :
    IsClopen (initial d b β) := by
  constructor
  · rw [← isOpen_compl_iff]
    intro x hx
    obtain ⟨k, hk⟩ := basic_above d b (lt_of_not_ge (show ¬ x.val ≤ β from hx))
    exact ⟨k, fun y hy => (show β < y.val from hk hy).not_ge⟩
  · intro x hx
    exact ⟨0, fun y hy => (show y.val ≤ x.val from basic_before d b x.val 0 hy).trans hx⟩

private theorem small_initial (d : DiamondSequence) (b : Bool) (β : Ω) :
    (initial d b β).Countable := by
  refine ((countable_initial β).image (Point.mk : Ω → Point d b)).mono ?_
  exact fun z hz => ⟨z.val, hz, rfl⟩

private instance : T2Space (Point d b) where
  t2 x y h := by
    have he : x.val ≠ y.val := fun e => h (congrArg Point.mk e)
    rcases he.lt_or_gt with l | l
    · have hc := clopen_initial d b x.val
      exact ⟨_, _, hc.isOpen, hc.isClosed.isOpen_compl, le_refl x.val, l.not_ge,
        disjoint_compl_right⟩
    · have hc := clopen_initial d b y.val
      exact ⟨_, _, hc.isClosed.isOpen_compl, hc.isOpen, l.not_ge, le_refl y.val,
        disjoint_compl_left⟩

private theorem patch_piece {a : Ω} {k n : ℕ} (hkn : k ≤ n) {p : Ω × Ω}
    (hp : p ∈ links d b a n) :
    patch (⟨p.1⟩ : Point d b) 0 ∩ (initial d b p.2)ᶜ ⊆ patch ⟨a⟩ k := by
  rintro x ⟨hx, hc⟩
  change x.val ∈ basic d b a k
  rw [basic]
  exact Or.inr ⟨n, hkn, p, hp, lt_of_not_ge hc, hx⟩

private theorem patch_link {a : Ω} {k n : ℕ} (hkn : k ≤ n) {p : Ω × Ω}
    (hp : p ∈ links d b a n) :
    (⟨p.1⟩ : Point d b) ∈ patch ⟨a⟩ k :=
  patch_piece hkn hp ⟨patch_self _ _, (link_before hp).1.not_ge⟩

private theorem compact_patch (z : Point d b) (k : ℕ) : IsCompact (patch z k) := by
  classical
  obtain ⟨a⟩ := z
  induction a using WellFoundedLT.induction generalizing k with
  | ind a ih =>
    rw [isCompact_iff_finite_subcover]
    intro ι U ho hcov
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (patch_self _ _))
    obtain ⟨l, hl⟩ := ho i _ hi
    let E (p : Ω × Ω) := patch (⟨p.1⟩ : Point d b) 0 ∩ (initial d b p.2)ᶜ
    let D := ⋃ n ∈ Ico k l, ⋃ p ∈ links d b a n, E p
    have hd : IsCompact D := by
      refine (finite_Ico k l).isCompact_biUnion fun n _ =>
        (finite_links d b a n).isCompact_biUnion fun p hp => ?_
      exact (ih p.1 (link_before hp).2 0).inter_right
        (clopen_initial d b p.2).isOpen.isClosed_compl
    have hs : D ⊆ patch (⟨a⟩ : Point d b) k :=
      iUnion₂_subset fun _ hn => iUnion₂_subset fun _ hp => patch_piece hn.1 hp
    obtain ⟨s, h⟩ := hd.elim_finite_subcover U ho (hs.trans hcov)
    refine ⟨insert i s, fun x hx => ?_⟩
    by_cases hxi : x ∈ U i
    · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hxi⟩
    have hxd : x ∈ D := by
      change x.val ∈ basic d b a k at hx
      rw [basic] at hx
      rcases hx with he | ⟨n, hn, p, hp, hc, hxp⟩
      · have heq : x = ⟨a⟩ := congrArg Point.mk he
        exact (hxi (heq.symm ▸ hi)).elim
      have hxE : x ∈ E p := ⟨hxp, hc.not_ge⟩
      have hnl := lt_of_not_ge fun hln => hxi (hl (patch_piece hln hp hxE))
      exact mem_iUnion₂.mpr ⟨n, ⟨hn, hnl⟩, mem_iUnion₂.mpr ⟨p, hp, hxE⟩⟩
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp (h hxd)
    exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hxj⟩

private instance : WeaklyLocallyCompactSpace (Point d b) :=
  ⟨fun z => ⟨patch z 0, compact_patch _ _, (open_patch z 0).mem_nhds (patch_self _ _)⟩⟩

/-! ## Small pieces and the individual factors -/

private theorem sep_piece {X : Type} [TopologicalSpace X] {F G C : Set X}
    (hc : IsClopen C) (h : SeparatedNhds (F ∩ C) (G ∩ C)) :
    SeparatedNhds (F ∩ C) G := by
  have he : SeparatedNhds (F ∩ C) Cᶜ :=
    ⟨C, Cᶜ, hc.isOpen, hc.isClosed.isOpen_compl, inter_subset_right,
      Subset.rfl, disjoint_compl_right⟩
  apply (h.union_right he).mono Subset.rfl
  intro x hx
  exact (em (x ∈ C)).imp (fun h => ⟨hx, h⟩) id

private theorem sep_countable {X : Type} [TopologicalSpace X] [RegularSpace X]
    {F G C : Set X} (hf : IsClosed F) (hg : IsClosed G) (hd : Disjoint F G)
    (hc : IsClopen C) (hC : C.Countable) : SeparatedNhds (F ∩ C) G := by
  have : Countable C := hC.to_subtype
  let v : C → X := Subtype.val
  have ho : IsOpenMap v := hc.isOpen.isOpenMap_subtypeVal
  have hv : Continuous v := continuous_subtypeVal
  obtain ⟨U, V, hu, hw, hx, hy, he⟩ :=
    normal_separation (hf.preimage hv) (hg.preimage hv) (hd.preimage v)
  refine sep_piece hc ⟨v '' U, v '' V, ho _ hu, ho _ hw, ?_, ?_,
    disjoint_image_of_injective Subtype.val_injective he⟩
  · rintro x ⟨h, h'⟩
    exact ⟨⟨x, h'⟩, hx h, rfl⟩
  · rintro x ⟨h, h'⟩
    exact ⟨⟨x, h'⟩, hy h, rfl⟩

private def High (A : Set (Point d b)) : Prop :=
  ∀ β : Ω, ∃ p ∈ A, β < p.val

private theorem bounded_of_not_high {A : Set (Point d b)} (h : ¬ High A) :
    ∃ β, A ⊆ initial d b β := by
  unfold High at h
  push Not at h
  exact h

/-- The diamond stages working on just one factor capture any countable
sequence of unbounded sets simultaneously. -/
private theorem common (A : ℕ → Set (Point d b)) (h : ∀ j, High (A j)) :
    ∃ x, ∀ j, x ∈ closure (A j) := by
  let S (j : ℕ) : Pairs := {p | (⟨p.1⟩ : Point d b) ∈ A j}
  have hs (j : ℕ) : Large (S j) := by
    intro β
    obtain ⟨x, hx, he⟩ := h j β
    exact ⟨(x.val, x.val), hx, he, he⟩
  obtain ⟨a, ha⟩ := realize d (some b) S hs 0 (by simp)
  refine ⟨⟨a⟩, fun j => mem_closure_iff.mpr ?_⟩
  intro U hu hx
  obtain ⟨k, hk⟩ := hu _ hx
  obtain ⟨n, hn, p, hp, q, _, hS⟩ := ha j k
  exact ⟨⟨p.1⟩, hk (patch_link hn hp), hS⟩

private theorem common_pair {A B : Set (Point d b)} (ha : High A) (hb : High B) :
    (closure A ∩ closure B).Nonempty := by
  let S := fun j : ℕ => if j = 0 then A else B
  have h (j : ℕ) : High (S j) := by unfold S; split <;> assumption
  obtain ⟨x, hx⟩ := common S h
  exact ⟨x, hx 0, hx 1⟩

private instance : NormalSpace (Point d b) where
  normal F G hf hg hd := by
    have sep {A B : Set (Point d b)} (ha : IsClosed A) (hb : IsClosed B)
        (he : Disjoint A B) (h : ¬ High A) : SeparatedNhds A B := by
      obtain ⟨β, hβ⟩ := bounded_of_not_high h
      exact (sep_countable ha hb he (clopen_initial d b β)
        (small_initial d b β)).mono (subset_inter Subset.rfl hβ) Subset.rfl
    by_cases h : High F
    · refine (sep hg hf hd.symm fun h' => ?_).symm
      have hn := common_pair h h'
      rw [hf.closure_eq, hg.closure_eq, hd.inter_eq] at hn
      exact not_nonempty_empty hn
    · exact sep hf hg hd h

private instance : CountablyParacompactSpace (Point d b) := by
  classical
  apply countablyParacompactSpace_iff_exists_open_iInter_closure_eq_empty.mpr
  intro F hc ha he
  have hex : ∃ N, ¬ High (F N) := by
    by_contra! h
    obtain ⟨x, hx⟩ := common F h
    exact (show (⋂ n, F n).Nonempty from
      ⟨x, mem_iInter.mpr fun n => (hc n).closure_eq ▸ hx n⟩).ne_empty he
  obtain ⟨N, hn⟩ := hex
  obtain ⟨β, hβ⟩ := bounded_of_not_high hn
  obtain ⟨e, heq⟩ := (small_initial d b β).exists_eq_range ⟨⟨β⟩, le_refl β⟩
  let W (n : ℕ) := (if N ≤ n then initial d b β else univ) \ (e '' Iic n \ F n)
  have hw (n : ℕ) : IsOpen (W n) ∧ F n ⊆ W n := by
    have hfin : (e '' Iic n \ F n).Finite := ((finite_Iic n).image _).sdiff
    constructor
    · apply IsOpen.sdiff _ hfin.isClosed
      split
      · exact (clopen_initial _ _ _).isOpen
      · exact isOpen_univ
    · intro z hz
      refine ⟨?_, fun h => h.2 hz⟩
      split
      · exact hβ (ha (by assumption) hz)
      · exact mem_univ _
  choose G ho hg hs using fun n =>
    normal_exists_closure_subset (hc n) (hw n).1 (hw n).2
  refine ⟨G, ho, hg, eq_empty_of_forall_notMem ?_⟩
  intro x hx
  have hxw (n : ℕ) : x ∈ W n := hs n (mem_iInter.mp hx n)
  have hxI : x ∈ initial d b β := by simpa only [le_refl, ↓reduceIte] using (hxw N).1
  obtain ⟨i, rfl⟩ := heq.subset hxI
  apply (show (⋂ n, F n).Nonempty from ?_).ne_empty he
  refine ⟨e i, mem_iInter.mpr fun n => ?_⟩
  by_contra h
  exact (hxw (max i n)).2 ⟨⟨i, le_max_left i n, rfl⟩, fun h' => h (ha (le_max_right i n) h')⟩

/-! ## Normal products -/

/-- Thin a set still meeting all final squares to bound the ranks that
it uses on the diagonal. -/
private theorem thin (d : DiamondSequence) {S : Pairs} (hs : Large S) :
    ∃ k : ℕ, ∃ T ⊆ S, Large T ∧ ∀ x, (x, x) ∈ T → rank d x ≤ k := by
  let T (n : ℕ) := {p ∈ S | p.1 = p.2 → rank d p.1 ≤ n}
  have hex : ∃ n, Large (T n) := by
    by_contra h
    have hb : ∀ n, ∃ β : Ω, ∀ p ∈ T n, β < p.1 → p.2 ≤ β := by
      unfold Large at h
      push Not at h
      exact h
    choose β hβ using hb
    obtain ⟨γ, hγ⟩ := exists_bound_of_countable (countable_range β)
    obtain ⟨p, hp, h₁, h₂⟩ := hs γ
    let n := rank d p.1
    have hn : β n < γ := hγ (mem_range_self n)
    exact (hn.trans h₂).not_ge (hβ n p ⟨hp, fun _ => le_rfl⟩ (hn.trans h₁))
  obtain ⟨n, hn⟩ := hex
  exact ⟨n, T n, sep_subset _ _, hn, fun _ h => h.2 rfl⟩

private def pair (p : Ω × Ω) : Point d b × Point d c := (⟨p.1⟩, ⟨p.2⟩)

private theorem pair_common (m : Option Bool)
    {F G : Set (Point d (m.getD false) × Point d (m.getD true))}
    (hf : Large (pair ⁻¹' F)) (hg : Large (pair ⁻¹' G)) :
    (closure F ∩ closure G).Nonempty := by
  obtain ⟨k, A, ha, hA, hk⟩ := thin d hf
  obtain ⟨l, B, hb, hB, hl⟩ := thin d hg
  let S (j : ℕ) := if j = 0 then A else B
  have hs (j : ℕ) : Large (S j) := by unfold S; split <;> assumption
  have h (j : ℕ) (z : Ω) (hz : (z, z) ∈ S j) : rank d z ≤ max k l := by
    unfold S at hz
    split at hz
    · exact (hk z hz).trans (le_max_left _ _)
    · exact (hl z hz).trans (le_max_right _ _)
  obtain ⟨a, had⟩ := realize d m S hs (max k l) (fun _ => h)
  let x := (⟨a⟩ : Point d (m.getD false))
  let y := (⟨a⟩ : Point d (m.getD true))
  have meet (j : ℕ) (C : Set (Point d (m.getD false) × Point d (m.getD true)))
      (hC : S j ⊆ pair ⁻¹' C) : (x, y) ∈ closure C := by
    apply mem_closure_iff.mpr
    intro O ho hx
    obtain ⟨U, hu, V, hv, he⟩ := mem_nhds_prod_iff.mp (ho.mem_nhds hx)
    obtain ⟨U', hu', huO, hxU⟩ := mem_nhds_iff.mp hu
    obtain ⟨V', hv', hvO, hyV⟩ := mem_nhds_iff.mp hv
    obtain ⟨i, hi⟩ := huO x hxU
    obtain ⟨r, hr⟩ := hvO y hyV
    obtain ⟨n, hn, p, hp, q, hq, hmem⟩ := had j (max i r)
    exact ⟨pair (p.1, q.1),
      he ⟨hu' (hi (patch_link (p := p) ((le_max_left _ _).trans hn) hp)),
        hv' (hr (patch_link (p := q) ((le_max_right _ _).trans hn) hq))⟩, hC hmem⟩
  exact ⟨(x, y), meet 0 F ha, meet 1 G hb⟩

private theorem countable_meet {X : Type} {A : Set X} (ha : A.Countable)
    (T : X → Set (Point d b)) (hc : ∀ x, IsClosed (T x))
    (h : ∀ x ∈ A, High (T x)) : ∃ y, ∀ x ∈ A, y ∈ T x := by
  rcases A.eq_empty_or_nonempty with rfl | hn
  · exact ⟨⟨Classical.arbitrary Ω⟩, fun x hx => False.elim hx⟩
  obtain ⟨e, he⟩ := ha.exists_eq_range hn
  obtain ⟨y, hy⟩ := common (fun n => T (e n)) fun n => h _ (he.symm.subset (mem_range_self n))
  refine ⟨y, fun x hx => ?_⟩
  obtain ⟨n, rfl⟩ := he.subset hx
  exact (hc _).closure_eq.subset (hy n)

private def fiber (F : Set (Point d b × Point d c)) (x : Point d b) :=
  (fun y => (x, y)) ⁻¹' F

private def tall (F : Set (Point d b × Point d c)) (β : Ω) :=
  {x ∈ initial d b β | High (fiber F x)}

private theorem closed_fiber {F : Set (Point d b × Point d c)} (hf : IsClosed F)
    (x : Point d b) : IsClosed (fiber F x) :=
  hf.preimage (continuous_const.prodMk continuous_id)

/-- Over a countable initial segment the unbounded fibers have common
points arbitrarily far out. This makes the set of such fibers closed. -/
private theorem closed_tall {F : Set (Point d b × Point d c)} (hf : IsClosed F)
    (β : Ω) : IsClosed (tall F β) := by
  apply isClosed_of_closure_subset
  intro x hx
  have hs : tall F β ⊆ initial d b β := sep_subset _ _
  refine ⟨closure_minimal hs (clopen_initial d b β).isClosed hx, ?_⟩
  intro γ
  let T := fun z => fiber F z ∩ (initial d c γ)ᶜ
  have ht (z : Point d b) : IsClosed (T z) :=
    (closed_fiber hf z).inter (clopen_initial d c γ).isOpen.isClosed_compl
  have h (z : Point d b) (hz : z ∈ tall F β) : High (T z) := by
    intro δ
    obtain ⟨y, hy, hδ⟩ := hz.2 (max γ δ)
    obtain ⟨h₁, h₂⟩ := max_lt_iff.mp hδ
    exact ⟨y, ⟨hy, h₁.not_ge⟩, h₂⟩
  obtain ⟨y, hy⟩ := countable_meet ((small_initial d b β).mono hs) T ht h
  have hsub : tall F β ⊆ {z | y ∈ T z} := hy
  have hcl : IsClosed {z | y ∈ T z} :=
    (hf.preimage (continuous_id.prodMk continuous_const)).inter
      ((clopen_initial d c γ).isOpen.isClosed_compl.preimage continuous_const)
  obtain ⟨hm, hl⟩ := closure_minimal hsub hcl hx
  exact ⟨y, hm, lt_of_not_ge hl⟩

private theorem tall_tail (F : Set (Point d b × Point d c)) (β : Ω) :
    ∃ γ, ∀ p ∈ F, p.1 ∈ initial d b β → γ < p.2.val → p.1 ∈ tall F β := by
  let A := {x ∈ initial d b β | ¬ High (fiber F x)}
  have ha : A.Countable := (small_initial d b β).mono (sep_subset _ _)
  have h (x : Point d b) (hx : x ∈ A) : (fiber F x).Countable := by
    obtain ⟨γ, hγ⟩ := bounded_of_not_high hx.2
    exact (small_initial d c γ).mono hγ
  obtain ⟨γ, hγ⟩ := exists_bound_of_countable
    ((ha.biUnion h).image (Point.val : Point d c → Ω))
  refine ⟨γ, fun p hp hl hu => ⟨hl, ?_⟩⟩
  by_contra hn
  exact not_lt_of_ge hu.le (hγ ⟨p.2, mem_iUnion₂.mpr ⟨p.1, ⟨hl, hn⟩, hp⟩, rfl⟩)

/-- Disjoint closed sets can be separated on every bounded strip. The
remaining rectangle after the tail separation is countable. -/
private theorem sep_strip {F G : Set (Point d b × Point d c)} (hf : IsClosed F)
    (hg : IsClosed G) (hd : Disjoint F G) (β : Ω) :
    SeparatedNhds (F ∩ Prod.fst ⁻¹' initial d b β) G := by
  have ht : Disjoint (tall F β) (tall G β) := by
    refine disjoint_left.mpr fun x hx hy => ?_
    obtain ⟨y, hyF, hyG⟩ := common_pair hx.2 hy.2
    exact disjoint_left.mp hd ((closed_fiber hf x).closure_eq.subset hyF)
      ((closed_fiber hg x).closure_eq.subset hyG)
  obtain ⟨α, ha⟩ := tall_tail F β
  obtain ⟨δ, hh⟩ := tall_tail G β
  let γ := max α δ
  let A := initial d b β
  let B := initial d c γ
  have hA := clopen_initial d b β
  have hB := clopen_initial d c γ
  have hs := (normal_separation (closed_tall hf β) (closed_tall hg β) ht).preimage
    (continuous_fst : Continuous (Prod.fst : Point d b × Point d c → Point d b))
  have hs' : SeparatedNhds (F ∩ (A ×ˢ Bᶜ)) (G ∩ (A ×ˢ Bᶜ)) := by
    refine hs.mono ?_ ?_
    · rintro p ⟨hp, hpa, hpb⟩
      exact ha p hp hpa ((le_max_left α δ).trans_lt (lt_of_not_ge hpb))
    · rintro p ⟨hp, hpa, hpb⟩
      exact hh p hp hpa ((le_max_right α δ).trans_lt (lt_of_not_ge hpb))
  have htail := sep_piece (hA.prod hB.compl) hs'
  have hhead := sep_countable hf hg hd (hA.prod hB)
    ((small_initial d b β).prod (small_initial d c γ))
  refine (hhead.union_left htail).mono ?_ Subset.rfl
  rintro p ⟨hp, hpa⟩
  by_cases hpb : p.2 ∈ B
  · exact Or.inl ⟨hp, hpa, hpb⟩
  · exact Or.inr ⟨hp, hpa, hpb⟩

private theorem small_product {F G : Set (Point d b × Point d c)} (hf : IsClosed F)
    (hg : IsClosed G) (hd : Disjoint F G) (h : ¬ Large (pair ⁻¹' F)) :
    SeparatedNhds F G := by
  unfold Large at h
  push Not at h
  obtain ⟨β, hβ⟩ := h
  have hh := sep_strip hf hg hd β
  have hv := (sep_strip (hf.preimage continuous_swap) (hg.preimage continuous_swap)
    (hd.preimage Prod.swap) β).preimage continuous_swap
  refine (hh.union_left hv).mono ?_ Subset.rfl
  rintro ⟨x, y⟩ hx
  rcases le_or_gt x.val β with h | h
  · exact Or.inl ⟨hx, h⟩
  · exact Or.inr ⟨hx, hβ (x.val, y.val) hx h⟩

private theorem normal_product (d : DiamondSequence) (m : Option Bool) :
    NormalSpace (Point d (m.getD false) × Point d (m.getD true)) where
  normal F G hf hg hd := by
    by_cases h : Large (pair ⁻¹' F)
    · refine (small_product hg hf hd.symm fun h' => ?_).symm
      have ht := pair_common m h h'
      rw [hf.closure_eq, hg.closure_eq, hd.inter_eq] at ht
      exact not_nonempty_empty ht
    · exact small_product hf hg hd h

/-! ## The obstruction on the diagonal -/

private abbrev Mixed (d : DiamondSequence) := Point d false × Point d true

private def tail (d : DiamondSequence) (n : ℕ) : Set (Mixed d) :=
  {p | p.1.val = p.2.val ∧ n ≤ rank d p.1.val}

private theorem closed_tail (d : DiamondSequence) (n : ℕ) : IsClosed (tail d n) := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  rintro ⟨⟨x⟩, ⟨y⟩⟩ hxy
  rcases lt_trichotomy x y with h | rfl | h
  · have hx := (clopen_initial d false x).isOpen.mem_nhds
      (show (⟨x⟩ : Point d false) ∈ initial d false x from le_refl x)
    have hy := (clopen_initial d true x).isClosed.isOpen_compl.mem_nhds
      (show (⟨y⟩ : Point d true) ∈ (initial d true x)ᶜ from h.not_ge)
    refine mem_of_superset (prod_mem_nhds hx hy) ?_
    rintro p ⟨hp, hq⟩ ⟨he, _⟩
    exact hq (show p.2.val ≤ x from he ▸ (show p.1.val ≤ x from hp))
  · have hx := (open_patch (⟨x⟩ : Point d false) 0).mem_nhds (patch_self _ _)
    have hy := (open_patch (⟨x⟩ : Point d true) 0).mem_nhds (patch_self _ _)
    refine mem_of_superset (prod_mem_nhds hx hy) ?_
    rintro p ⟨hp, hq⟩ ⟨he, hn⟩
    have hy' : p.2.val ∈ basic d true x 0 := hq
    rw [← he] at hy'
    exact hxy ⟨rfl, hn.trans (common_rank d x p.1.val hp hy')⟩
  · have hx := (clopen_initial d false y).isClosed.isOpen_compl.mem_nhds
      (show (⟨x⟩ : Point d false) ∈ (initial d false y)ᶜ from h.not_ge)
    have hy := (clopen_initial d true y).isOpen.mem_nhds
      (show (⟨y⟩ : Point d true) ∈ initial d true y from le_refl y)
    refine mem_of_superset (prod_mem_nhds hx hy) ?_
    rintro p ⟨hp, hq⟩ ⟨he, _⟩
    exact hp (show p.1.val ≤ y from he.symm ▸ (show p.2.val ≤ y from hq))

private theorem tail_large (d : DiamondSequence) (n : ℕ) :
    Large (pair ⁻¹' tail d n) := by
  intro β
  obtain ⟨a, ha, he⟩ := rank_large d n β
  exact ⟨(a, a), ⟨rfl, he.ge⟩, ha, ha⟩

private theorem not_cp (d : DiamondSequence) : ¬ CountablyParacompactSpace (Mixed d) := by
  intro h
  have ha : Antitone (tail d) := fun _ _ hi _ hp => ⟨hp.1, hi.trans hp.2⟩
  have he : ⋂ n, tail d n = ∅ := by
    refine eq_empty_of_forall_notMem fun p hp => ?_
    exact Nat.not_succ_le_self _ (mem_iInter.mp hp (rank d p.1.val + 1)).2
  obtain ⟨G, ho, hg, _, hmiss⟩ :=
    CountablyParacompactSpace.exists_open_iInter_closure_eq_empty (closed_tail d) ha he
  have hb (n : ℕ) : ∃ β : Ω, ∀ a > β, (⟨a⟩, ⟨a⟩) ∈ G n := by
    by_contra! hn
    have hbig : Large (pair ⁻¹' (G n)ᶜ) := by
      intro β
      obtain ⟨a, ha, h⟩ := hn β
      exact ⟨(a, a), h, ha, ha⟩
    have ht := pair_common none (tail_large d n) hbig
    rw [(closed_tail d n).closure_eq, (ho n).isClosed_compl.closure_eq] at ht
    obtain ⟨p, hp, hp'⟩ := ht
    exact hp' (hg n hp)
  choose β hβ using hb
  obtain ⟨a, ha⟩ := exists_bound_of_countable (countable_range β)
  have hm : (⋂ n, closure (G n)).Nonempty :=
    ⟨(⟨a⟩, ⟨a⟩), mem_iInter.mpr fun n => subset_closure (hβ n a (ha (mem_range_self n)))⟩
  exact hm.ne_empty hmiss

/-- TBE-OP-0971. Under diamond, two normal countably paracompact
Hausdorff spaces can have a Dowker product. -/
public theorem op0971 (h : OrdinalCombinatorics.Diamond) :
    PearlTopologyProceedings2.RudinF8ProductDowkerWithoutDowkerFactorZfc := by
  obtain ⟨d⟩ := h
  exact ⟨Point d false, Point d true, inferInstance, inferInstance, inferInstance, inferInstance,
    fun hd => hd.2.2 inferInstance, fun hd => hd.2.2 inferInstance, normal_product d none,
    inferInstance, not_cp d⟩

/-- TBE-OP-11747. Under diamond, the disjoint sum is a countably
paracompact normal space with a Dowker square. -/
public theorem op11747 (h : OrdinalCombinatorics.Diamond) :
    SourceVariants.NormalCountablyParacompactDowkerSquareZfc := by
  obtain ⟨d⟩ := h
  let A := Point d false
  let B := Point d true
  have : NormalSpace (A × A) := normal_product d (some false)
  have : NormalSpace (B × B) := normal_product d (some true)
  have : NormalSpace (A × B) := normal_product d none
  have : NormalSpace (B × A) := (Homeomorph.prodComm A B).normalSpace
  have : NormalSpace (A × (A ⊕ B)) := Homeomorph.prodSumDistrib.symm.normalSpace
  have : NormalSpace (B × (A ⊕ B)) := Homeomorph.prodSumDistrib.symm.normalSpace
  have hn : NormalSpace ((A ⊕ B) × (A ⊕ B)) := Homeomorph.sumProdDistrib.symm.normalSpace
  refine ⟨A ⊕ B, inferInstance, inferInstance, inferInstance,
    countablyParacompactSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩, hn, inferInstance, ?_⟩
  intro hcp
  exact not_cp d ((IsClosedEmbedding.inl (Y := B)).prodMap
    (IsClosedEmbedding.inr (X := A))).countablyParacompactSpace

end

end TopologyByExample.OpenProblems.Resolved.MixedDowker
