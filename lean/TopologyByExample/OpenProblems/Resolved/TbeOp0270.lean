/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 Zhongshu Li. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Zhongshu Li
-/
module

public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1

/-!
# A collectionwise normal, para-Lindelöf Dowker space

The points are pairs of a real column and a natural level. A set is open when each of its points
`(a, m + 1)` has a finite list of tests such that every point `(b, m)` of the level below passing
them lies in the set. The tests are indexed by a well ordered set of `2 ^ 𝔠` tags, and each tag
carries a request: a neighbourhood assignment, a family of sets indexed by the reals, and a height.
Every tag performs two tests at once. One compares the countable sets of possible indices of the
neighbourhoods containing the two points, which gives locally countable refinements. The other,
up to the height of the tag, compares the member of the family named by the two columns. This single
many-valued test separates discrete families, so the space is collectionwise normal.

Countable paracompactness fails because open supersets of all upper tails meet. The column
witnessing this is chosen after playing countably many finite reservation games. The
games may also reserve the *value* of the many-valued test: a single
representative with a value in a countable pool, or two representatives with different values,
can always be found, and the latter forces the chosen column to miss the family.

The universal codes, the guarded commands, the reservation games and their scheduling adapt the
construction of Zhongshu Li, *A Submetrizable Para-Lindelöf Dowker Space*,
<https://hexagonmath.org/abs/2612.09250v1>, as formalised in
`TopologyByExample.OpenProblems.Resolved.DowkerConstruction` (Apache-2.0). The discrete layers
follow Z. Balogh, *A small Dowker space in ZFC*, Proc. Amer. Math. Soc. 124 (1996), 2555-2560.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Cardinal TopologicalSpace
open TopologyByExample TopologyByExample.OpenProblems

noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0270

/-! ### Points, tags and universal codes -/

structure Dot where
  col : ℝ
  lvl : ℕ

structure Tag where
  val : Set ℝ

abbrev Label := Option ℝ
abbrev Small (α : Type) := {S : Set α // S.Countable}
abbrev Proposal := Option Label × Small Dot

local instance smallInhabited {α : Type} : Inhabited (Small α) := ⟨⟨∅, countable_empty⟩⟩

lemma codeProd {α β : Type} (ha : #α ≤ 𝔠) (hb : #β ≤ 𝔠) : #(α × β) ≤ 𝔠 := by
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' ha hb).trans_eq (mul_eq_self aleph0_le_continuum)

lemma codeMap {α β : Type} [Countable α] (hb : #β ≤ 𝔠) : #(α → β) ≤ 𝔠 := by
  rw [mk_arrow, lift_id, lift_id]
  exact ((power_le_power_right hb).trans
    (power_le_power_left continuum_ne_zero mk_le_aleph0)).trans_eq continuum_power_aleph0

lemma tiny {α : Type} [Countable α] : #α ≤ 𝔠 := mk_le_aleph0.trans aleph0_le_continuum

lemma dot_le : #Dot ≤ 𝔠 := by
  have hi : Injective (fun p : Dot => (p.col, p.lvl)) := by
    rintro ⟨a, n⟩ ⟨b, m⟩ h
    simp only [Prod.mk.injEq] at h
    rw [h.1, h.2]
  exact (mk_le_of_injective hi).trans (codeProd mk_real.le tiny)

lemma small_le : #(Small Dot) ≤ 𝔠 := by
  classical
  let enum (s : Small Dot) : Option (ℕ → Dot) :=
    if h : s.val.Nonempty then some (s.property.exists_eq_range h).choose else none
  have recover (s : Small Dot) : (enum s).elim (∅ : Set Dot) Set.range = s.val := by
    unfold enum
    split
    · next h => exact (s.property.exists_eq_range h).choose_spec.symm
    · next h => exact (Set.not_nonempty_iff_eq_empty.mp h).symm
  have hi : Injective enum := fun a b he => Subtype.ext (by rw [← recover a, he, recover])
  refine (mk_le_of_injective hi).trans ?_
  rw [mk_option]
  exact (add_le_add (codeMap dot_le) (one_le_aleph0.trans aleph0_le_continuum)).trans_eq
    (add_eq_self aleph0_le_continuum)

lemma proposal_le : #Proposal ≤ 𝔠 := by
  refine codeProd ?_ small_le
  rw [mk_option, mk_option, mk_real]
  have h1 : (1 : Cardinal.{0}) ≤ 𝔠 := one_le_aleph0.trans aleph0_le_continuum
  have h2 : (𝔠 : Cardinal.{0}) + 1 = 𝔠 := add_one_of_aleph0_le aleph0_le_continuum
  rw [h2, h2]

def blank : Proposal := (none, default)

structure Table where
  point : ℕ × ℕ → ℝ
  row : ℕ → (Set (ℕ × ℕ) × Proposal)

def Table.trace (u : Table) (p : Tag) : Set (ℕ × ℕ) := {i | u.point i ∈ p.val}

open Classical in
def Table.run (u : Table) (p : Tag) : Proposal :=
  if h : ∃ k, (u.row k).1 = u.trace p then (u.row h.choose).2 else blank

lemma tableSmall : #Table ≤ 𝔠 := by
  let f (u : Table) := (u.point, u.row)
  have hi : Injective f := by
    rintro ⟨a, b⟩ ⟨c, d⟩ e
    simpa [f] using e
  refine (mk_le_of_injective hi).trans (codeProd (codeMap ?_) (codeMap (codeProd ?_ proposal_le)))
  · exact mk_real.le
  · rw [mk_set]
    exact power_le_power_left (by norm_num : (2 : Cardinal.{0}) ≠ 0) mk_le_aleph0

lemma tag_ext {p q : Tag} (h : ∀ s, s ∈ p.val ↔ s ∈ q.val) : p = q := by
  rcases p with ⟨a⟩
  rcases q with ⟨b⟩
  exact congrArg Tag.mk (Set.ext h)

lemma canStore (S : Set Tag) (hS : S.Countable) (r : Tag → Proposal) :
    ∃ u : Table, ∀ p ∈ S, u.run p = r p := by
  classical
  by_cases hs : S.Nonempty
  · obtain ⟨p, hp⟩ := hS.exists_eq_range hs
    have sep (i : ℕ × ℕ) : ∃ s, (s ∈ (p i.1).val ↔ s ∈ (p i.2).val) → p i.1 = p i.2 := by
      by_contra! hf
      exact (hf 0).2 (tag_ext fun s => (hf s).1)
    choose z hz using sep
    let t (q : Tag) : Set (ℕ × ℕ) := {i | z i ∈ q.val}
    let u : Table := ⟨z, fun k => (t (p k), r (p k))⟩
    refine ⟨u, ?_⟩
    rw [hp]
    rintro _ ⟨i, rfl⟩
    have h : ∃ k, (u.row k).1 = u.trace (p i) := ⟨i, rfl⟩
    have e : t (p h.choose) = t (p i) := h.choose_spec
    have e' : p h.choose = p i := hz (h.choose, i) (Set.ext_iff.mp e (h.choose, i))
    rw [Table.run, dite_eq_left h]
    exact congrArg r e'
  · exact ⟨⟨fun _ => 0, fun _ => (∅, blank)⟩, fun p hp => (hs ⟨p, hp⟩).elim⟩

lemma universal_exists : ∃ u : ℝ → Tag → Proposal,
    ∀ M : Set Tag, M.Countable → ∀ r : Tag → Proposal, ∀ Z : Set ℝ, Z.Countable →
      ∃ b : ℝ, b ∉ Z ∧ ∀ p ∈ M, u b p = r p := by
  classical
  have : Nonempty Table := ⟨⟨fun _ => 0, fun _ => (∅, blank)⟩⟩
  obtain ⟨e⟩ := (Cardinal.le_def (Table × ℝ) ℝ).mp
    ((codeProd tableSmall mk_real.le).trans_eq mk_real.symm)
  refine ⟨fun b => (invFun e b).1.run, fun S hS r Z hZ => ?_⟩
  obtain ⟨t, ht⟩ := canStore S hS r
  have fresh : ∃ a : ℝ, e (t, a) ∉ Z := by
    by_contra! h
    let f (a : ℝ) : Z := ⟨e (t, a), h a⟩
    have hf : Injective f := fun _ _ he =>
      congrArg Prod.snd (e.injective (congrArg Subtype.val he))
    have : Countable Z := hZ.to_subtype
    exact aleph0_lt_continuum.not_ge (mk_real.symm.le.trans
      ((mk_le_of_injective hf).trans mk_le_aleph0))
  obtain ⟨a, ha⟩ := fresh
  refine ⟨e (t, a), ha, ?_⟩
  simpa only [leftInverse_invFun e.injective (t, a)] using ht

def code : ℝ → Tag → Proposal := universal_exists.choose

lemma code_universal (M : Set Tag) (hM : M.Countable) (r : Tag → Proposal) (Z : Set ℝ)
    (hZ : Z.Countable) : ∃ b : ℝ, b ∉ Z ∧ ∀ p ∈ M, code b p = r p :=
  universal_exists.choose_spec M hM r Z hZ

/-! ### Well ordering the requests -/

lemma sizeTag : #Tag = 2 ^ 𝔠 := by
  let e : Tag ≃ Set ℝ := ⟨Tag.val, Tag.mk, fun _ => rfl, fun _ => rfl⟩
  rw [mk_congr e, mk_set, mk_real]

lemma largeTag : 𝔠 < #Tag := by rw [sizeTag]; exact Cardinal.cantor _

lemma infTag : ℵ₀ ≤ #Tag := aleph0_le_continuum.trans largeTag.le

lemma prodTag {α β : Type} (ha : #α ≤ #Tag) (hb : #β ≤ #Tag) : #(α × β) ≤ #Tag := by
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' ha hb).trans_eq (mul_eq_self infTag)

lemma mapTag {α β : Type} (ha : #α ≤ 𝔠) (hb : #β ≤ #Tag) : #(α → β) ≤ #Tag := by
  rw [mk_arrow, lift_id, lift_id]
  refine (power_le_power_right hb).trans ((power_le_power_left
    (aleph0_pos.trans_le infTag).ne' ha).trans_eq ?_)
  rw [sizeTag, ← Cardinal.power_mul, mul_eq_self aleph0_le_continuum]

lemma evade {A : Type} [LinearOrder A] [WellFoundedLT A]
    (sizeA : #A = 2 ^ 𝔠)
    (ho : (#A).ord = Ordinal.type (fun x y : A => x < y))
    (S : Set A) (hs : #S ≤ 𝔠)
    (e : A → A) (he : Injective e) : ∃ b, ∀ s ∈ S, s < e b := by
  have largeA : 𝔠 < #A := by rw [sizeA]; exact Cardinal.cantor _
  have infA := aleph0_le_continuum.trans largeA.le
  have cof : #S < (#A).ord.cof := by
    rw [sizeA]
    exact hs.trans_lt (lt_cof_ord_power aleph0_le_continuum (by norm_num))
  let f (s : S) := Iic s.val
  have bound : #(⋃ s : S, f s) < #A := by
    exact (mk_iUnion_le f).trans_lt (mul_lt_of_lt infA (hs.trans_lt largeA)
      (Cardinal.iSup_lt_of_lt_cof_ord cof fun s => mk_Iic_lt s.val ho infA))
  by_contra! hn
  have sub : range e ⊆ ⋃ s : S, f s := by
    rintro _ ⟨b, rfl⟩
    obtain ⟨s, hs', h⟩ := hn b
    exact mem_iUnion.mpr ⟨⟨s, hs'⟩, h⟩
  have hle := mk_le_mk_of_subset sub
  rw [Cardinal.mk_range_eq e he] at hle
  exact bound.not_ge hle

abbrev Cover := Dot → Set Dot

structure Request where
  fam : ℝ → Set Dot
  ht : ℕ
  nbhd : Cover

lemma request_le : #Request ≤ #Tag := by
  let f (r : Request) := (r.fam, r.ht, r.nbhd)
  have hi : Injective f := by
    rintro ⟨a, b, c⟩ ⟨a', b', c'⟩ e
    simpa [f] using e
  have hs : #(Set Dot) ≤ #Tag := by
    rw [mk_set, sizeTag]
    exact power_le_power_left two_ne_zero dot_le
  exact (mk_le_of_injective hi).trans (prodTag (mapTag mk_real.le hs)
    (prodTag (mk_le_aleph0.trans infTag) (mapTag dot_le hs)))

lemma enumerate :
    ∃ (_ : LinearOrder Tag) (_ : WellFoundedLT Tag) (A : Tag → Request),
      ∀ (r : Request) (S : Set Tag), #S ≤ 𝔠 → ∃ t, A t = r ∧ ∀ s ∈ S, s < t := by
  obtain ⟨o, w, ho⟩ := exists_ord_eq_type_lt Tag
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp (prodTag request_le (le_refl #Tag))
  let _ : Nonempty (Request × Tag) := ⟨⟨fun _ => ∅, 0, fun _ => univ⟩, ⟨∅⟩⟩
  refine ⟨o, w, fun t => (invFun e t).1, ?_⟩
  intro r S hs
  obtain ⟨b, hb⟩ := evade sizeTag ho S hs (fun i => e (r, i))
    (fun _ _ h => congrArg Prod.snd (e.injective h))
  refine ⟨e (r, b), ?_, hb⟩
  exact congrArg Prod.fst (leftInverse_invFun e.injective (r, b))

local instance tagOrder : LinearOrder Tag := enumerate.choose
local instance tagWf : WellFoundedLT Tag := enumerate.choose_spec.choose

def menu : Tag → Request := enumerate.choose_spec.choose_spec.choose

lemma tries (r : Request) (S : Set Tag) (hS : #S ≤ 𝔠) : ∃ t, menu t = r ∧ ∀ s ∈ S, s < t :=
  enumerate.choose_spec.choose_spec.choose_spec r S hS

/-! ### Commands, legality and the values of the tests -/

abbrev Stage := WithTop Tag

structure Cmd where
  tags : Finset Tag
  ask : Finset (Tag × Dot)
  excl : Finset ℝ

def Cmd.nil : Cmd := ⟨∅, ∅, ∅⟩

open Classical in
def Cmd.join (g h : Cmd) : Cmd := ⟨g.tags ∪ h.tags, g.ask ∪ h.ask, g.excl ∪ h.excl⟩

open Classical in
def Cmd.below (g : Cmd) (t : Tag) : Cmd := ⟨g.tags.filter (· < t), g.ask, g.excl⟩

abbrev Vals := Tag → Dot → Set Dot × Label

def ob (E : Vals) (t : Tag) (g : Cmd) (x y : Dot) : Prop :=
  (E t y).1 ⊆ (E t x).1 ∧ (∀ p ∈ (E t x).1, (t, p) ∈ g.ask → p ∈ (E t y).1) ∧
    (x.lvl ≤ (menu t).ht → (E t y).2 = (E t x).2)

def pass (E : Vals) (g : Cmd) (x y : Dot) : Prop :=
  y.lvl + 1 = x.lvl ∧ y.col ∉ g.excl ∧ ∀ t ∈ g.tags, ob E t g x y

lemma pass_mono {E : Vals} {g h : Cmd} {x y : Dot} (h1 : g.tags ⊆ h.tags) (h2 : g.ask ⊆ h.ask)
    (h3 : g.excl ⊆ h.excl) (hp : pass E h x y) : pass E g x y :=
  ⟨hp.1, fun he => hp.2.1 (h3 he), fun t ht =>
    let q := hp.2.2 t (h1 ht)
    ⟨q.1, fun p hx ha => q.2.1 p hx (h2 ha), q.2.2⟩⟩

def before (j : Stage) (g : Cmd) : Prop := ∀ t ∈ g.tags, (t : Stage) < j

def sends (E : Vals) (j : Stage) (V : Set Dot) (x : Dot) : Prop :=
  ∃ g : Cmd, before j g ∧ ∀ y, pass E g x y → y ∈ V

def legal (E : Vals) (t : Tag) (r : Request) : Prop :=
  (∀ x, x ∈ r.nbhd x) ∧ (∀ i x, x ∈ r.nbhd i → sends E t (r.nbhd i) x) ∧
    (∀ i j x, x ∈ r.fam i → x ∈ r.fam j → i = j) ∧
    ∀ z i j, (r.nbhd z ∩ r.fam i).Nonempty → (r.nbhd z ∩ r.fam j).Nonempty → i = j

lemma law_transfer {t : Tag} {E E' : Vals} (he : ∀ s, s < t → E s = E' s) (r : Request) :
    legal E t r → legal E' t r := by
  rintro ⟨h1, h2, h3, h4⟩
  refine ⟨h1, fun i x hx => ?_, h3, h4⟩
  obtain ⟨g, hg, hs⟩ := h2 i x hx
  refine ⟨g, hg, fun y hp => hs y ⟨hp.1, hp.2.1, fun s hs => ?_⟩⟩
  have e := he s (WithTop.coe_lt_coe.mp (hg s hs))
  unfold ob
  rw [e]
  exact hp.2.2 s hs

open Classical in
def admitted (E : Vals) (t : Tag) : Request :=
  if legal E t (menu t) then menu t else ⟨fun _ => ∅, (menu t).ht, fun _ => univ⟩

lemma admittedLegal (E : Vals) (t : Tag) : legal E t (admitted E t) := by
  unfold admitted
  split
  · assumption
  · refine ⟨fun _ => mem_univ _, fun _ _ _ => ?_, fun _ _ _ h => h.elim,
      fun _ _ _ h => ?_⟩
    · exact ⟨Cmd.nil, by simp [before, Cmd.nil], fun _ _ => mem_univ _⟩
    · obtain ⟨_, _, h⟩ := h
      exact h.elim

lemma admitted_ht (E : Vals) (t : Tag) : (admitted E t).ht = (menu t).ht := by
  unfold admitted
  split <;> rfl

open Classical in
def lab (F : ℝ → Set Dot) (p : Dot) : Label := if h : ∃ i, p ∈ F i then some h.choose else none

open Classical in
def assignFrom (r : Request) (t : Tag) (x : Dot) : Set Dot × Label :=
  (if x ∈ ⋃ z ∈ (code x.col t).2.val, r.nbhd z then (code x.col t).2.val else {x},
    if x.lvl < r.ht then (code x.col t).1.getD (lab r.fam ⟨x.col, r.ht⟩)
    else if x.lvl = r.ht then lab r.fam x else none)

lemma valsExist : ∃ E : Vals, ∀ t, E t = assignFrom (admitted E t) t := by
  classical
  let step (t : Tag) (f : ∀ s, s < t → Dot → Set Dot × Label) :=
    assignFrom (admitted (fun s => if h : s < t then f s h else fun _ => (∅, none)) t) t
  let E : Vals := wellFounded_lt.fix step
  refine ⟨E, fun t => ?_⟩
  have h : E t = step t (fun s _ => E s) := wellFounded_lt.fix_eq step t
  rw [h]
  let S : Vals := fun s => if _ : s < t then E s else fun _ => (∅, none)
  change assignFrom (admitted S t) t = _
  have hs : ∀ s, s < t → S s = E s := by
    intro s h
    simp [S, h]
  have iffOK : legal S t (menu t) ↔ legal E t (menu t) :=
    ⟨law_transfer hs _, law_transfer (fun s h => (hs s h).symm) _⟩
  have he : admitted S t = admitted E t := by
    simp only [admitted, iffOK]
  rw [he]

def vals : Vals := valsExist.choose

def R (t : Tag) (x : Dot) : Set Dot := (vals t x).1
def V (t : Tag) (x : Dot) : Label := (vals t x).2
def H (t : Tag) : Cover := (admitted vals t).nbhd
def F (t : Tag) : ℝ → Set Dot := (admitted vals t).fam

lemma valid (t : Tag) : legal vals t (admitted vals t) := admittedLegal _ _

lemma vals_eq (t : Tag) (x : Dot) : vals t x = assignFrom (admitted vals t) t x :=
  congrFun (valsExist.choose_spec t) x

open Classical in
lemma R_eq (t : Tag) (x : Dot) :
    R t x = if x ∈ ⋃ z ∈ (code x.col t).2.val, H t z then (code x.col t).2.val else {x} :=
  congrArg Prod.fst (vals_eq t x)

open Classical in
lemma V_eq (t : Tag) (x : Dot) :
    V t x = if x.lvl < (menu t).ht then (code x.col t).1.getD (lab (F t) ⟨x.col, (menu t).ht⟩)
      else if x.lvl = (menu t).ht then lab (F t) x else none := by
  have h := congrArg Prod.snd (vals_eq t x)
  simp only [assignFrom, admitted_ht] at h
  exact h

lemma R_countable (t : Tag) (x : Dot) : (R t x).Countable := by
  rw [R_eq]
  split
  · exact (code x.col t).2.property
  · exact countable_singleton _

lemma witness (t : Tag) (x : Dot) : ∃ z ∈ R t x, x ∈ H t z := by
  rw [R_eq]
  split
  · next h =>
    obtain ⟨z, hz, hx⟩ := mem_iUnion₂.mp h
    exact ⟨z, hz, hx⟩
  · exact ⟨x, mem_singleton _, (valid t).1 x⟩

lemma take {t : Tag} {x z : Dot} (hz : z ∈ (code x.col t).2.val) (hx : x ∈ H t z) :
    R t x = (code x.col t).2.val := by
  rw [R_eq]
  exact ite_eq_left (mem_iUnion₂.mpr ⟨z, hz, hx⟩)

lemma V_copy {t : Tag} {a : ℝ} {m : ℕ} (hc : (code a t).1 = none) (hm : m + 1 ≤ (menu t).ht) :
    V t ⟨a, m⟩ = V t ⟨a, m + 1⟩ := by
  rw [V_eq, V_eq]
  dsimp only
  rw [ite_eq_left (show m < (menu t).ht by omega), hc]
  rcases hm.lt_or_eq with h | h
  · rw [ite_eq_left h]
  · rw [ite_eq_right (show ¬ m + 1 < (menu t).ht by omega), ite_eq_left h, h]
    rfl

/-! ### The topology -/

instance layerTopology : TopologicalSpace Dot where
  IsOpen U := ∀ x ∈ U, sends vals ⊤ U x
  isOpen_univ := fun _ _ =>
    ⟨Cmd.nil, by simp [before, Cmd.nil], fun _ _ => mem_univ _⟩
  isOpen_inter U W hU hW x hx := by
    classical
    obtain ⟨g, hg, hs⟩ := hU x hx.1
    obtain ⟨h, hh, ht⟩ := hW x hx.2
    refine ⟨g.join h, fun t htm => (Finset.mem_union.mp htm).elim (hg t) (hh t), fun y hp => ?_⟩
    exact ⟨hs y (pass_mono (h := g.join h) Finset.subset_union_left Finset.subset_union_left
        Finset.subset_union_left hp),
      ht y (pass_mono (h := g.join h) Finset.subset_union_right Finset.subset_union_right
        Finset.subset_union_right hp)⟩
  isOpen_sUnion S hS x hx := by
    obtain ⟨U, hU, hxU⟩ := hx
    obtain ⟨g, hg, hs⟩ := hS U hU x hxU
    exact ⟨g, hg, fun y hp => ⟨U, hU, hs y hp⟩⟩

lemma opened_iff {U : Set Dot} : IsOpen U ↔ ∀ x ∈ U, sends vals ⊤ U x := Iff.rfl

lemma by_tags {U : Set Dot}
    (h : ∀ x ∈ U, ∃ g : Cmd, ∀ y, pass vals g x y → y ∈ U) : IsOpen U := by
  intro x hx
  obtain ⟨g, hg⟩ := h x hx
  exact ⟨g, fun _ _ => WithTop.coe_lt_top _, hg⟩

lemma initialOpen (n : ℕ) : IsOpen {x : Dot | x.lvl < n} := by
  refine by_tags fun x hx => ⟨Cmd.nil, fun y hp => ?_⟩
  have h := hp.1
  have : x.lvl < n := hx
  change y.lvl < n
  omega

instance : T1Space Dot := by
  refine ⟨fun p => ⟨by_tags fun x hx => ⟨⟨∅, ∅, {p.col}⟩, fun y hp h => ?_⟩⟩⟩
  apply hp.2.1
  rw [Finset.mem_singleton]
  exact congrArg Dot.col h

/-! ### Every request is eventually admitted -/

lemma exists_admitted (r : Request) (h1 : ∀ x, x ∈ r.nbhd x) (h2 : ∀ i, IsOpen (r.nbhd i))
    (h3 : ∀ i j x, x ∈ r.fam i → x ∈ r.fam j → i = j)
    (h4 : ∀ z i j, (r.nbhd z ∩ r.fam i).Nonempty → (r.nbhd z ∩ r.fam j).Nonempty → i = j) :
    ∃ t, menu t = r ∧ admitted vals t = r := by
  let I := {p : Dot × Dot // p.2 ∈ r.nbhd p.1}
  have steps (p : I) : sends vals ⊤ (r.nbhd p.val.1) p.val.2 := h2 p.val.1 p.val.2 p.property
  unfold sends at steps
  choose g _ hs using steps
  have hI : #I ≤ 𝔠 :=
    (mk_le_of_injective (f := fun p : I => p.val) Subtype.val_injective).trans
      (codeProd dot_le dot_le)
  let S := ⋃ p : I, ((g p).tags : Set Tag)
  have small : #S ≤ 𝔠 := by
    refine (mk_iUnion_le _).trans ((mul_le_mul' hI ?_).trans_eq
      (mul_eq_self aleph0_le_continuum))
    exact ciSup_le' fun _ => tiny
  obtain ⟨t, he, hb⟩ := tries r S small
  have ok : legal vals t (menu t) := by
    rw [he]
    refine ⟨h1, fun i x hx => ?_, h3, h4⟩
    let p : I := ⟨(i, x), hx⟩
    exact ⟨g p, fun s hsm => WithTop.coe_lt_coe.mpr (hb s (mem_iUnion.mpr ⟨p, hsm⟩)), hs p⟩
  refine ⟨t, he, ?_⟩
  unfold admitted
  rw [ite_eq_left ok, he]

/-! ### Locally countable refinements -/

lemma paraLindelof : IsParaLindelof Dot := by
  intro 𝒰 hu hc
  have pick (x : Dot) : ∃ u ∈ 𝒰, x ∈ u := by
    have : x ∈ ⋃₀ 𝒰 := hc ▸ mem_univ _
    exact this
  choose W hW hx using pick
  obtain ⟨t, _, ht⟩ := exists_admitted ⟨fun _ => ∅, 0, W⟩ hx (fun x => hu _ (hW x))
    (fun _ _ _ h => h.elim) (fun _ _ _ h => by
      obtain ⟨_, _, h⟩ := h
      exact h.elim)
  have hH : H t = W := congrArg Request.nbhd ht
  refine ⟨Dot, fun z => W z ∩ {x | z ∈ R t x}, ?_, fun z => ⟨?_, W z, hW z, inter_subset_left⟩, ?_⟩
  · intro x
    refine ⟨{y | R t y ⊆ R t x}, ?_, Subset.rfl, (R_countable t x).mono ?_⟩
    · refine by_tags fun y hy => ⟨⟨{t}, ∅, ∅⟩, fun y' hp => ?_⟩
      exact (hp.2.2 t (Finset.mem_singleton_self _)).1.trans hy
    · rintro z ⟨y, hy, _, hz⟩
      exact hy hz
  · classical
    refine by_tags fun x h => ?_
    obtain ⟨g, _, hg⟩ := hu _ (hW z) x h.1
    refine ⟨g.join ⟨{t}, {(t, z)}, ∅⟩, fun y hp => ⟨hg y (pass_mono
      (h := g.join ⟨{t}, {(t, z)}, ∅⟩) Finset.subset_union_left Finset.subset_union_left
      Finset.subset_union_left hp), ?_⟩⟩
    have q := hp.2.2 t (Finset.mem_union_right _ (Finset.mem_singleton_self _))
    exact q.2.1 z h.2 (Finset.mem_union_right _ (Finset.mem_singleton_self _))
  · refine eq_univ_of_forall fun x => ?_
    obtain ⟨z, hz, hxz⟩ := witness t x
    exact mem_iUnion.mpr ⟨z, hH ▸ hxz, hz⟩

/-! ### Separating discrete families -/

lemma lab_mem {F : ℝ → Set Dot} (hd : ∀ i j x, x ∈ F i → x ∈ F j → i = j) {p : Dot} {i : ℝ}
    (h : p ∈ F i) : lab F p = some i := by
  have he : ∃ i, p ∈ F i := ⟨i, h⟩
  unfold lab
  rw [dite_eq_left he]
  exact congrArg some (hd _ _ _ he.choose_spec h)

lemma lab_cases (F : ℝ → Set Dot) (p : Dot) : lab F p = none ∨ ∃ i, p ∈ F i ∧ lab F p = some i := by
  unfold lab
  split
  · next h => exact Or.inr ⟨_, h.choose_spec, rfl⟩
  · exact Or.inl rfl

lemma separate (G : ℝ → Set Dot) (hc : ∀ i, IsClosed (G i))
    (hd : ∀ x : Dot, ∃ W : Set Dot, IsOpen W ∧ x ∈ W ∧
      ∀ i j, (W ∩ G i).Nonempty → (W ∩ G j).Nonempty → i = j) :
    ∃ U : ℝ → Set Dot, (∀ i, IsOpen (U i) ∧ G i ⊆ U i) ∧
      Pairwise (fun i j => Disjoint (U i) (U j)) := by
  choose W hW hxW hm using hd
  have uniq : ∀ i j x, x ∈ G i → x ∈ G j → i = j := fun i j x hi hj =>
    hm x i j ⟨x, hxW x, hi⟩ ⟨x, hxW x, hj⟩
  have req (h : ℕ) : ∃ t, menu t = ⟨G, h, W⟩ ∧ admitted vals t = ⟨G, h, W⟩ :=
    exists_admitted ⟨G, h, W⟩ hxW hW uniq hm
  choose t htm hta using req
  have hht (h : ℕ) : (menu (t h)).ht = h := congrArg Request.ht (htm h)
  have hF (h : ℕ) : F (t h) = G := congrArg Request.fam (hta h)
  have low (h : ℕ) (y : Dot) (e : y.lvl = h) : V (t h) y = lab G y := by
    rw [V_eq, hht, hF, ite_eq_right (by omega), ite_eq_left e]
  have closedRest (i : ℝ) : IsClosed (⋃ r : {r : ℝ // r ≠ i}, G r) := by
    refine LocallyFinite.isClosed_iUnion (fun x => ?_) fun r => hc _
    refine ⟨W x, (hW x).mem_nhds (hxW x), Set.Subsingleton.finite fun a ha b hb => ?_⟩
    obtain ⟨p, hp, hq⟩ := ha
    obtain ⟨p', hp', hq'⟩ := hb
    exact Subtype.ext (hm x _ _ ⟨p, hq, hp⟩ ⟨p', hq', hp'⟩)
  let A (i : ℝ) (h : ℕ) : Set Dot := {x | x.lvl ≤ h ∧ V (t h) x = some i}
  let B (i : ℝ) (k : ℕ) : Set Dot :=
    {x | (x.lvl ≤ k → V (t k) x = none ∨ V (t k) x = some i) ∧
      (k < x.lvl → ∀ r, x ∈ G r → r = i)}
  have openA (i : ℝ) (h : ℕ) : IsOpen (A i h) := by
    refine by_tags fun x hx => ⟨⟨{t h}, ∅, ∅⟩, fun y hp => ?_⟩
    have q := hp.2.2 (t h) (Finset.mem_singleton_self _)
    have e := hp.1
    have hx1 := hx.1
    refine ⟨by omega, (q.2.2 (by rw [hht]; exact hx1)).trans hx.2⟩
  have openB (i : ℝ) (k : ℕ) : IsOpen (B i k) := by
    classical
    refine by_tags fun x hx => ?_
    by_cases hk : x.lvl ≤ k
    · refine ⟨⟨{t k}, ∅, ∅⟩, fun y hp => ?_⟩
      have q := hp.2.2 (t k) (Finset.mem_singleton_self _)
      have e := hp.1
      have ev : V (t k) y = V (t k) x := q.2.2 (by rw [hht]; exact hk)
      refine ⟨fun _ => ?_, fun h => by omega⟩
      rw [ev]
      exact hx.1 hk
    · have out : x ∈ (⋃ r : {r : ℝ // r ≠ i}, G r)ᶜ := by
        rintro h
        obtain ⟨r, hr⟩ := mem_iUnion.mp h
        exact r.property (hx.2 (by omega) _ hr)
      obtain ⟨g, _, hg⟩ := (closedRest i).isOpen_compl x out
      refine ⟨g, fun y hp => ?_⟩
      have far : ∀ r, y ∈ G r → r = i := by
        intro r hr
        by_contra hne
        exact hg y hp (mem_iUnion.mpr ⟨⟨r, hne⟩, hr⟩)
      refine ⟨fun hy => ?_, fun _ => far⟩
      have e := hp.1
      rw [low k y (by omega)]
      rcases lab_cases G y with h | ⟨r, hr, h⟩
      · exact Or.inl h
      · exact Or.inr (h.trans (congrArg some (far r hr)))
  refine ⟨fun i => ⋃ h, A i h ∩ ⋂ k ∈ Iio h, B i k, fun i => ⟨?_, fun x hx => ?_⟩, ?_⟩
  · exact isOpen_iUnion fun h => (openA i h).inter
      ((finite_Iio h).isOpen_biInter fun k _ => openB i k)
  · refine mem_iUnion.mpr ⟨x.lvl, ⟨le_rfl, ?_⟩, mem_iInter₂.mpr fun k hk => ?_⟩
    · rw [low _ x rfl]
      exact lab_mem uniq hx
    · have : k < x.lvl := hk
      exact ⟨fun h => by omega, fun _ r hr => uniq _ _ _ hr hx⟩
  · have apart (i j : ℝ) (h h' : ℕ) (y : Dot) (lt : h < h') (hi : y ∈ A i h)
        (hj : y ∈ ⋂ k ∈ Iio h', B j k) : i = j := by
      have b := (mem_iInter₂.mp hj h lt).1 hi.1
      rw [hi.2] at b
      rcases b with b | b
      · exact (Option.some_ne_none _ b).elim
      · exact Option.some.inj b
    intro i j ne
    rw [Set.disjoint_left]
    intro y hi hj
    obtain ⟨h, hA, hB⟩ := mem_iUnion.mp hi
    obtain ⟨h', hA', hB'⟩ := mem_iUnion.mp hj
    apply ne
    rcases lt_trichotomy h h' with lt | rfl | lt
    · exact apart i j h h' y lt hA hB'
    · exact Option.some.inj (hA.2.symm.trans hA'.2)
    · exact (apart j i h' h y lt hA' hB).symm

lemma collectionwise : IsCollectionwiseNormal Dot := by
  classical
  intro ι G hc hd
  let J := {i : ι // (G i).Nonempty}
  choose c hcm using fun i : J => i.property
  have cinj : Injective c := by
    intro i j h
    obtain ⟨W, _, hx, hm⟩ := hd (c i)
    exact Subtype.ext (hm _ _ ⟨c i, hx, hcm i⟩ ⟨c i, hx, h ▸ hcm j⟩)
  obtain ⟨d⟩ := (Cardinal.le_def Dot ℝ).mp (dot_le.trans_eq mk_real.symm)
  let e : J → ℝ := fun i => d (c i)
  have einj : Injective e := d.injective.comp cinj
  let K (r : ℝ) : Set Dot := ⋃ i : {i : J // e i = r}, G i.val.val
  have mem (r : ℝ) (x : Dot) : x ∈ K r ↔ ∃ i : J, e i = r ∧ x ∈ G i.val := by
    constructor
    · intro h
      obtain ⟨i, hi⟩ := mem_iUnion.mp h
      exact ⟨i.val, i.property, hi⟩
    · rintro ⟨i, hi, h⟩
      exact mem_iUnion.mpr ⟨⟨i, hi⟩, h⟩
  have one (r : ℝ) (i : J) (hi : e i = r) : K r = G i.val := by
    ext x
    rw [mem]
    exact ⟨fun ⟨j, hj, h⟩ => einj (hj.trans hi.symm) ▸ h, fun h => ⟨i, hi, h⟩⟩
  have closedK (r : ℝ) : IsClosed (K r) := by
    by_cases h : ∃ i : J, e i = r
    · obtain ⟨i, hi⟩ := h
      rw [one r i hi]
      exact hc _
    · have : K r = ∅ := by
        refine eq_empty_of_forall_notMem fun x hx => h ?_
        obtain ⟨i, hi, _⟩ := (mem r x).mp hx
        exact ⟨i, hi⟩
      rw [this]
      exact isClosed_empty
  have discreteK : ∀ x : Dot, ∃ W : Set Dot, IsOpen W ∧ x ∈ W ∧
      ∀ i j, (W ∩ K i).Nonempty → (W ∩ K j).Nonempty → i = j := by
    intro x
    obtain ⟨W, hW, hx, hm⟩ := hd x
    refine ⟨W, hW, hx, fun r s ⟨p, hp, hpr⟩ ⟨q, hq, hqs⟩ => ?_⟩
    obtain ⟨i, hi, hpi⟩ := (mem r p).mp hpr
    obtain ⟨j, hj, hqj⟩ := (mem s q).mp hqs
    have : i = j := Subtype.ext (hm _ _ ⟨p, hp, hpi⟩ ⟨q, hq, hqj⟩)
    rw [← hi, ← hj, this]
  obtain ⟨U, hU, hdis⟩ := separate K closedK discreteK
  refine ⟨fun i => if h : (G i).Nonempty then U (e ⟨i, h⟩) else ∅, fun i => ?_, fun i j ne => ?_⟩
  · dsimp only
    split
    · next h =>
      refine ⟨(hU _).1, ?_⟩
      rw [← one _ ⟨i, h⟩ rfl]
      exact (hU _).2
    · next h => exact ⟨isOpen_empty, fun x hx => (h ⟨x, hx⟩).elim⟩
  · dsimp only
    by_cases hi : (G i).Nonempty
    · by_cases hj : (G j).Nonempty
      · rw [dite_eq_left hi, dite_eq_left hj]
        exact hdis fun h => ne (congrArg Subtype.val (einj h))
      · rw [dite_eq_right hj]
        exact disjoint_empty _
    · rw [dite_eq_right hi]
      exact empty_disjoint _

lemma normal : NormalSpace Dot := by
  refine ⟨fun A B hA hB hAB => ?_⟩
  have hd : OpenProblems.IsDiscreteFamily (fun b : Bool => cond b A B) := by
    intro x
    by_cases hx : x ∈ A
    · refine ⟨Bᶜ, hB.isOpen_compl, disjoint_left.mp hAB hx, fun i j hi hj => ?_⟩
      have key : ∀ i : Bool, (Bᶜ ∩ cond i A B).Nonempty → i = true := by
        rintro (_ | _) ⟨p, hp, hq⟩
        · exact (hp hq).elim
        · rfl
      rw [key i hi, key j hj]
    · refine ⟨Aᶜ, hA.isOpen_compl, hx, fun i j hi hj => ?_⟩
      have key : ∀ i : Bool, (Aᶜ ∩ cond i A B).Nonempty → i = false := by
        rintro (_ | _) ⟨p, hp, hq⟩
        · rfl
        · exact (hp hq).elim
      rw [key i hi, key j hj]
  obtain ⟨U, hU, hdis⟩ := collectionwise Bool _ (fun b => by cases b <;> assumption) hd
  exact ⟨U true, U false, (hU true).1, (hU false).1, (hU true).2, (hU false).2,
    hdis (by decide : true ≠ false)⟩

/-! ### Guarded commands -/

def guardAt (t : Tag) (g : Cmd) (x : Dot) : Prop :=
  ∀ y, pass vals (g.below t) x y → (code y.col t).2.val = R t x → R t y = R t x

lemma prepare (j : Stage) (x : Dot) (U : Set Dot) (hs : sends vals j U x) :
    ∃ g : Cmd, before j g ∧ (∀ t ∈ g.tags, guardAt t g x) ∧
      ∀ y, pass vals g x y → y ∈ U := by
  classical
  induction j using WellFoundedLT.induction generalizing U with
  | ind j ih =>
    obtain ⟨f, hf, htr⟩ := hs
    have one (t : Tag) : ∃ g : Cmd, t ∈ f.tags →
        ∃ z ∈ R t x, before t g ∧ (∀ s ∈ g.tags, guardAt s g x) ∧
          ∀ y, pass vals g x y → y ∈ H t z := by
      by_cases ht : t ∈ f.tags
      · obtain ⟨z, hz, hx⟩ := witness t x
        obtain ⟨g, hg⟩ := ih t (hf t ht) _ ((valid t).2.1 z x hx)
        exact ⟨g, fun _ => ⟨z, hz, hg⟩⟩
      · exact ⟨Cmd.nil, fun h => (ht h).elim⟩
    choose k hk using one
    let g : Cmd := ⟨f.tags ∪ f.tags.biUnion (fun t => (k t).tags),
      f.ask ∪ f.tags.biUnion (fun t => (k t).ask),
      f.excl ∪ f.tags.biUnion (fun t => (k t).excl)⟩
    have sub (t : Tag) (ht : t ∈ f.tags) : (k t).tags ⊆ g.tags ∧ (k t).ask ⊆ g.ask ∧
        (k t).excl ⊆ g.excl :=
      ⟨(Finset.subset_biUnion_of_mem (fun t => (k t).tags) ht).trans Finset.subset_union_right,
        (Finset.subset_biUnion_of_mem (fun t => (k t).ask) ht).trans Finset.subset_union_right,
        (Finset.subset_biUnion_of_mem (fun t => (k t).excl) ht).trans Finset.subset_union_right⟩
    refine ⟨g, fun s hsm => ?_, fun s hsm => ?_, fun y hp => htr y (pass_mono (h := g)
      Finset.subset_union_left Finset.subset_union_left Finset.subset_union_left hp)⟩
    · rcases Finset.mem_union.mp hsm with h | h
      · exact hf s h
      · obtain ⟨t, ht, h⟩ := Finset.mem_biUnion.mp h
        obtain ⟨_, _, hb, _⟩ := hk t ht
        exact (hb s h).trans (hf t ht)
    · rcases Finset.mem_union.mp hsm with h | h
      · obtain ⟨z, hz, hb, _, hinto⟩ := hk s h
        intro y hp hc
        have hp' : pass vals (k s) x y := by
          refine pass_mono (h := g.below s) (fun r hr => ?_) (sub s h).2.1 (sub s h).2.2 hp
          exact Finset.mem_filter.mpr
            ⟨(sub s h).1 hr, WithTop.coe_lt_coe.mp (hb r hr)⟩
        exact (take (hc.ge hz) (hinto y hp')).trans hc
      · obtain ⟨t, ht, h⟩ := Finset.mem_biUnion.mp h
        obtain ⟨_, _, _, hg, _⟩ := hk t ht
        intro y hp hc
        refine hg s h y (pass_mono (h := g.below s) ?_ (sub t ht).2.1 (sub t ht).2.2 hp) hc
        exact Finset.filter_subset_filter _ (sub t ht).1

/-! ### The finite reservation game -/

abbrev Token := Tag ⊕ Label

structure Game where
  dem : Tag → ℝ → Set Dot
  rng : Tag → ℝ → Set Dot
  nd : ℝ → Finset Token

def Game.res (g : Game) (A : Set ℝ) (t : Tag) (P : Finset Dot) (L : Set Dot) : Set ℝ :=
  {a | a ∈ A ∧ g.dem t a ⊆ ↑P ∧ L ⊆ g.rng t a}

open Classical in
def Win (g : Game) : List Tag → Set ℝ → Finset Token → Prop
  | [], A, Q => ∀ Z : Set Token, Z.Countable → ∃ a ∈ A, ∀ e ∈ g.nd a, e ∈ Z → e ∈ Q
  | t :: rs, A, Q => ∀ Z : Set Token, Z.Countable → ∃ (q : Finset Token) (P : Finset Dot),
      (∀ e ∈ q, e ∉ Z) ∧ ∀ L : Set Dot, L.Countable → Win g rs (g.res A t P L) (Q ∪ q)

lemma res_mono (g : Game) {A B : Set ℝ} (h : A ⊆ B) (t : Tag) (P : Finset Dot)
    {L M : Set Dot} (hl : M ⊆ L) : g.res A t P L ⊆ g.res B t P M :=
  fun _ ha => ⟨h ha.1, ha.2.1, hl.trans ha.2.2⟩

lemma win_mono (g : Game) (rs : List Tag) {A B : Set ℝ} {Q : Finset Token} (h : A ⊆ B)
    (hw : Win g rs A Q) : Win g rs B Q := by
  induction rs generalizing A B Q with
  | nil =>
    intro Z hZ
    obtain ⟨a, ha, hn⟩ := hw Z hZ
    exact ⟨a, h ha, hn⟩
  | cons t rs ih =>
    intro Z hZ
    obtain ⟨q, P, hq, hr⟩ := hw Z hZ
    exact ⟨q, P, hq, fun L hL => ih (res_mono g h t P Subset.rfl) (hr L hL)⟩

lemma win_union (g : Game) (rs : List Tag) {I : Type} [Countable I] (A : I → Set ℝ)
    (B : Set ℝ) (Q : Finset Token) (hsub : B ⊆ ⋃ i, A i) (hw : Win g rs B Q) :
    ∃ i, Win g rs (A i) Q := by
  induction rs generalizing A B Q with
  | nil =>
    by_contra! hn
    have bad (i : I) : ∃ Z : Set Token, Z.Countable ∧
        ∀ a ∈ A i, ∃ e ∈ g.nd a, e ∈ Z ∧ e ∉ Q := by
      have h := hn i
      simp only [Win, not_forall, not_exists, not_and] at h
      obtain ⟨Z, hZ, h⟩ := h
      refine ⟨Z, hZ, fun a ha => ?_⟩
      obtain ⟨e, he, h1, h2⟩ := h a ha
      exact ⟨e, he, h1, h2⟩
    choose Z hZ hb using bad
    obtain ⟨a, ha, hok⟩ := hw (⋃ i, Z i) (countable_iUnion hZ)
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hsub ha)
    obtain ⟨e, he, h1, h2⟩ := hb i a hi
    exact h2 (hok e he (mem_iUnion.mpr ⟨i, h1⟩))
  | cons t rs ih =>
    by_contra! hn
    have bad (i : I) : ∃ Z : Set Token, Z.Countable ∧ ∀ (q : Finset Token) (P : Finset Dot),
        (∀ e ∈ q, e ∉ Z) → ∃ L : Set Dot, L.Countable ∧
          ¬ Win g rs (g.res (A i) t P L) (by classical exact Q ∪ q) := by
      have h := hn i
      rw [Win] at h
      by_contra! hc
      exact h fun Z hZ => by
        obtain ⟨q, P, hq, hr⟩ := hc Z hZ
        exact ⟨q, P, hq, hr⟩
    choose Z hZ hb using bad
    obtain ⟨q, P, hq, hr⟩ := hw (⋃ i, Z i) (countable_iUnion hZ)
    have lose (i : I) := hb i q P fun e he h => hq e he (mem_iUnion.mpr ⟨i, h⟩)
    choose L hL hl using lose
    classical
    obtain ⟨i, hi⟩ := ih (fun i => g.res (A i) t P (⋃ i, L i)) _ _ (by
      intro a ha
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hsub ha.1)
      exact mem_iUnion.mpr ⟨i, hi, ha.2⟩) (hr _ (countable_iUnion hL))
    exact hl i (win_mono g rs (res_mono g Subset.rfl t P (subset_iUnion L i)) hi)

open Classical in
def Game.labelled (g : Game) (ℓ : ℝ → Label) : Game :=
  { g with nd := fun a => insert (Sum.inr (ℓ a)) (g.nd a) }

open Classical in
lemma win_lift (g : Game) (ℓ : ℝ → Label) (d : Label) (rs : List Tag) (A : Set ℝ)
    (Q : Finset Token) (hA : ∀ a ∈ A, ℓ a = d) (hw : Win g rs A Q) :
    Win (g.labelled ℓ) rs A (insert (Sum.inr d) Q) := by
  induction rs generalizing A Q with
  | nil =>
    intro Z hZ
    obtain ⟨a, ha, hn⟩ := hw Z hZ
    refine ⟨a, ha, fun e he hz => ?_⟩
    rcases Finset.mem_insert.mp he with h | h
    · rw [h, hA a ha]
      exact Finset.mem_insert_self _ _
    · exact Finset.mem_insert_of_mem (hn e h hz)
  | cons t rs ih =>
    intro Z hZ
    obtain ⟨q, P, hq, hr⟩ := hw Z hZ
    refine ⟨q, P, hq, fun L hL => ?_⟩
    rw [Finset.insert_union]
    exact ih _ _ (fun a ha => hA a ha.1) (hr L hL)

open Classical in
lemma win_avoid (g : Game) (ℓ : ℝ → Label) (rs : List Tag) (A : Set ℝ) (Q : Finset Token)
    (hn : ¬ Win (g.labelled ℓ) rs A Q) :
    ∃ E : Set Label, E.Countable ∧ ¬ Win g rs {a | a ∈ A ∧ ℓ a ∉ E} Q := by
  induction rs generalizing A Q with
  | nil =>
    simp only [Win, not_forall, not_exists, not_and] at hn
    obtain ⟨Z, hZ, hb⟩ := hn
    refine ⟨Sum.inr ⁻¹' Z, hZ.preimage Sum.inr_injective, fun hw => ?_⟩
    obtain ⟨a, ha, hok⟩ := hw Z hZ
    obtain ⟨e, he, h1, h2⟩ := hb a ha.1
    rcases Finset.mem_insert.mp he with h | h
    · exact ha.2 (show Sum.inr (ℓ a) ∈ Z from h ▸ h1)
    · exact h2 (hok e h h1)
  | cons t rs ih =>
    have bad : ∃ Z : Set Token, Z.Countable ∧ ∀ (q : Finset Token) (P : Finset Dot),
        (∀ e ∈ q, e ∉ Z) → ∃ L : Set Dot, L.Countable ∧
          ¬ Win (g.labelled ℓ) rs (g.res A t P L) (Q ∪ q) := by
      by_contra! hc
      exact hn fun Z hZ => by
        obtain ⟨q, P, hq, hr⟩ := hc Z hZ
        exact ⟨q, P, hq, hr⟩
    obtain ⟨Z, hZ, hb⟩ := bad
    let E : Set Label := Sum.inr ⁻¹' Z
    have hE : E.Countable := hZ.preimage Sum.inr_injective
    by_cases hw : Win g (t :: rs) {a | a ∈ A ∧ ℓ a ∉ E} Q
    swap
    · exact ⟨E, hE, hw⟩
    exfalso
    obtain ⟨q, P, hq, hr⟩ := hw Z hZ
    obtain ⟨L₀, hL₀, hl⟩ := hb q P hq
    obtain ⟨E', hE', hl'⟩ := ih _ _ hl
    have : Countable ↥(E' \ E) := (hE'.mono sdiff_subset).to_subtype
    have pick : ∃ d : ↥(E' \ E), ∀ L : Set Dot, L.Countable → L₀ ⊆ L →
        Win g rs {a | a ∈ g.res {a | a ∈ A ∧ ℓ a ∉ E} t P L ∧ ℓ a = d.val} (Q ∪ q) := by
      have split (L : Set Dot) (hL : L.Countable) (h0 : L₀ ⊆ L) : ∃ d : ↥(E' \ E),
          Win g rs {a | a ∈ g.res {a | a ∈ A ∧ ℓ a ∉ E} t P L ∧ ℓ a = d.val} (Q ∪ q) := by
        let C : Option ↥(E' \ E) → Set ℝ := fun o => o.elim
          {a | a ∈ g.res A t P L₀ ∧ ℓ a ∉ E'}
          (fun d => {a | a ∈ g.res {a | a ∈ A ∧ ℓ a ∉ E} t P L ∧ ℓ a = d.val})
        obtain ⟨o, ho⟩ := win_union g rs C _ _ (by
          intro a ha
          by_cases h : ℓ a ∈ E'
          · exact mem_iUnion.mpr ⟨some ⟨ℓ a, h, ha.1.2⟩, ha, rfl⟩
          · exact mem_iUnion.mpr ⟨none, ⟨ha.1.1, ha.2.1, h0.trans ha.2.2⟩, h⟩) (hr L hL)
        cases o with
        | none => exact (hl' ho).elim
        | some d => exact ⟨d, ho⟩
      by_contra! hc
      choose L hL h0 hf using hc
      have hU : (L₀ ∪ ⋃ d, L d).Countable := hL₀.union (countable_iUnion hL)
      obtain ⟨d, hd⟩ := split _ hU subset_union_left
      refine hf d (win_mono g rs (fun a ha => ?_) hd)
      exact ⟨res_mono g Subset.rfl t P
        ((subset_iUnion L d).trans subset_union_right) ha.1, ha.2⟩
    obtain ⟨d, hd⟩ := pick
    refine hn fun Z' hZ' => ?_
    have : ¬ ∀ L : Set Dot, L.Countable →
        Win (g.labelled ℓ) rs (g.res A t P L) (Q ∪ insert (Sum.inr d.val) q) := by
      intro hall
      obtain ⟨L, hL, hf⟩ := hb (insert (Sum.inr d.val) q) P (fun e he => by
        rcases Finset.mem_insert.mp he with h | h
        · subst h
          exact d.property.2
        · exact hq e h)
      exact hf (hall L hL)
    refine (this fun L hL => ?_).elim
    have w := win_lift g ℓ d.val rs _ _ (by intro a ha; exact ha.2)
      (hd (L ∪ L₀) (hL.union hL₀) subset_union_right)
    rw [Finset.union_insert]
    refine win_mono _ rs ?_ w
    intro a ha
    exact ⟨ha.1.1.1, ha.1.2.1, subset_union_left.trans ha.1.2.2⟩

lemma win_split (g : Game) (ℓ : ℝ → Label) (rs : List Tag) (A : Set ℝ) (Q : Finset Token)
    (hw : Win g rs A Q) :
    (∃ d, Win g rs {a | a ∈ A ∧ ℓ a = d} Q) ∨ Win (g.labelled ℓ) rs A Q := by
  by_contra! hc
  obtain ⟨hm, hn⟩ := hc
  obtain ⟨E, hE, he⟩ := win_avoid g ℓ rs A Q hn
  have : Countable ↥E := hE.to_subtype
  let C : Option ↥E → Set ℝ := fun o => o.elim {a | a ∈ A ∧ ℓ a ∉ E}
    (fun d => {a | a ∈ A ∧ ℓ a = d.val})
  obtain ⟨o, ho⟩ := win_union g rs C A Q (by
    intro a ha
    by_cases h : ℓ a ∈ E
    · exact mem_iUnion.mpr ⟨some ⟨ℓ a, h⟩, ha, rfl⟩
    · exact mem_iUnion.mpr ⟨none, ha, h⟩) hw
  cases o with
  | none => exact he ho
  | some d => exact hm _ ho

/-! ### The jobs -/

abbrev Pattern := ℕ × ℕ

abbrev upper (k : Pattern) (a : ℝ) : Dot := ⟨a, k.2 + 1⟩

variable (G : ℕ → Set Dot)

def goal (j : Stage) (k : Pattern) (a : ℝ) : Set Dot :=
  WithTop.recTopCoe (G k.1) (fun t => H t (upper k a)) j

def eligible (j : Stage) (k : Pattern) (a : ℝ) : Prop := upper k a ∈ goal G j k a

def accept (j : Stage) (k : Pattern) (a : ℝ) (g : Cmd) : Prop :=
  before j g ∧ (∀ t ∈ g.tags, guardAt t g (upper k a)) ∧
    ∀ y, pass vals g (upper k a) y → y ∈ goal G j k a

open Classical in
def cmd (j : Stage) (k : Pattern) (a : ℝ) : Cmd :=
  if h : ∃ g, accept G j k a g then h.choose else Cmd.nil

lemma cmdSpec (hG : ∀ N, IsOpen (G N)) {j : Stage} {k : Pattern} {a : ℝ}
    (h : eligible G j k a) : accept G j k a (cmd G j k a) := by
  have hp : sends vals j (goal G j k a) (upper k a) := by
    unfold eligible at h
    induction j using WithTop.recTopCoe with
    | top => exact hG _ _ h
    | coe t => exact (valid t).2.1 _ _ h
  have ex : ∃ g, accept G j k a g := prepare j _ _ hp
  unfold cmd
  rw [dite_eq_left ex]
  exact ex.choose_spec

lemma cmd_before (j : Stage) (k : Pattern) (a : ℝ) : before j (cmd G j k a) := by
  unfold cmd
  split
  · next h => exact h.choose_spec.1
  · simp [before, Cmd.nil]

open Classical in
def ell (j : Stage) (k : Pattern) (a : ℝ) : Label :=
  WithTop.recTopCoe none (fun t =>
    if h : ∃ i, (H t (upper k a) ∩ F t i).Nonempty then some h.choose else none) j

lemma ell_eq {t : Tag} {k : Pattern} {a i : ℝ} (h : (H t (upper k a) ∩ F t i).Nonempty) :
    ell t k a = some i := by
  classical
  have he : ∃ i, (H t (upper k a) ∩ F t i).Nonempty := ⟨i, h⟩
  change (if h : ∃ i, (H t (upper k a) ∩ F t i).Nonempty then some h.choose else none) = _
  rw [dite_eq_left he]
  exact congrArg some ((valid t).2.2.2 _ _ _ he.choose_spec h)

open Classical in
def game (j : Stage) (k : Pattern) : Game where
  dem t a := {p | (t, p) ∈ (cmd G j k a).ask ∧ p ∈ R t (upper k a)}
  rng t a := R t (upper k a)
  nd a := (cmd G j k a).tags.image Sum.inl

structure Query where
  job : Stage
  pat : Pattern
  S : Finset Tag
  d : Finset (Tag × Label)

def cand (q : Query) : Set ℝ :=
  {a | eligible G q.job q.pat a ∧ q.S ⊆ (cmd G q.job q.pat a).tags ∧
    ∀ p ∈ q.d, V p.1 (upper q.pat a) = p.2}

def rounds (q : Query) : List Tag := q.S.sort (· ≤ ·)

open Classical in
def fixed (q : Query) : Finset Token := q.S.image Sum.inl

def QWin (q : Query) : Prop :=
  Win (game G q.job q.pat) (rounds q) (cand G q) (fixed q)

def Mono (q : Query) : Prop :=
  ∃ d, Win (game G q.job q.pat) (rounds q)
    {a | a ∈ cand G q ∧ ell q.job q.pat a = d} (fixed q)

open Classical in
def dstar (q : Query) : Label := if h : Mono G q then h.choose else none

open Classical in
def playGame (q : Query) : Game :=
  if Mono G q then game G q.job q.pat
  else (game G q.job q.pat).labelled (ell q.job q.pat)

open Classical in
def playSet (q : Query) : Set ℝ :=
  if Mono G q then {a | a ∈ cand G q ∧ ell q.job q.pat a = dstar G q} else cand G q

lemma play_wins (q : Query) (h : QWin G q) :
    Win (playGame G q) (rounds q) (playSet G q) (fixed q) := by
  unfold playGame playSet
  by_cases hm : Mono G q
  · rw [ite_eq_left hm, ite_eq_left hm]
    unfold dstar
    rw [dite_eq_left hm]
    exact hm.choose_spec
  · rw [ite_eq_right hm, ite_eq_right hm]
    exact (win_split _ (ell q.job q.pat) _ _ _ h).resolve_left hm

/-! ### Countable closure of the parameters -/

abbrev Atom := Token ⊕ Dot
abbrev Pool := Set Atom

abbrev tagAtom (t : Tag) : Atom := Sum.inl (Sum.inl t)
abbrev labAtom (d : Label) : Atom := Sum.inl (Sum.inr d)

def tags (M : Pool) : Set Tag := tagAtom ⁻¹' M
def labs (M : Pool) : Set Label := labAtom ⁻¹' M
def dots (M : Pool) : Set Dot := Sum.inr ⁻¹' M
def toks (M : Pool) : Set Token := Sum.inl ⁻¹' M
def stages (M : Pool) : Set Stage := insert ⊤ ((fun t : Tag => (t : Stage)) '' tags M)

lemma tagCount {M : Pool} (h : M.Countable) : (tags M).Countable :=
  h.preimage (Sum.inl_injective.comp Sum.inl_injective)
lemma labCount {M : Pool} (h : M.Countable) : (labs M).Countable :=
  h.preimage (Sum.inl_injective.comp Sum.inr_injective)
lemma dotCount {M : Pool} (h : M.Countable) : (dots M).Countable :=
  h.preimage Sum.inr_injective
lemma tokCount {M : Pool} (h : M.Countable) : (toks M).Countable :=
  h.preimage Sum.inl_injective
lemma stageCount {M : Pool} (h : M.Countable) : (stages M).Countable :=
  ((tagCount h).image _).insert _

lemma stageKey {M : Pool} {t : Tag} : (t : Stage) ∈ stages M ↔ t ∈ tags M := by
  simp [stages]

lemma stageMono {M N : Pool} (h : M ⊆ N) : stages M ⊆ stages N :=
  insert_subset_insert (image_mono (preimage_mono h))

structure State where
  job : Stage
  pat : Pattern
  rs : List Tag
  cd : Tag
  Q : Finset Token

/-- The parameters of a query belong to the pool. -/
def QIn (M : Pool) (q : Query) : Prop :=
  q.job ∈ stages M ∧ (∀ t ∈ q.S, t ∈ tags M) ∧
    ∀ p ∈ q.d, p.1 ∈ tags M ∧ p.2 ∈ labs M

def SIn (M : Pool) (s : State) : Prop :=
  s.job ∈ stages M ∧ (∀ t ∈ s.rs, t ∈ tags M) ∧ s.cd ∈ tags M ∧ ∀ e ∈ s.Q, e ∈ toks M

abbrev Ticket := Query ⊕ (State × Finset Token × Finset Dot)

def permitted (M : Pool) : Ticket → Prop
  | .inl q => QIn M q
  | .inr r => SIn M r.1 ∧ (∀ e ∈ r.2.1, e ∈ toks M) ∧ ∀ p ∈ r.2.2, p ∈ dots M

open Classical in
def Beats (g : Game) (A : Set ℝ) (Q : Finset Token) : List Tag → Set Token → Prop
  | [], Z => ∃ a ∈ A, ∀ e ∈ g.nd a, e ∈ Z → e ∈ Q
  | t :: rs, Z => ∃ (q : Finset Token) (P : Finset Dot), (∀ e ∈ q, e ∉ Z) ∧
      ∀ L : Set Dot, L.Countable → Win g rs (g.res A t P L) (Q ∪ q)

lemma win_iff (g : Game) (A : Set ℝ) (Q : Finset Token) (rs : List Tag) :
    Win g rs A Q ↔ ∀ Z : Small Token, Beats g A Q rs Z.val := by
  cases rs with
  | nil =>
    exact ⟨fun h Z => h Z.val Z.property, fun h Z hZ => h ⟨Z, hZ⟩⟩
  | cons t rs =>
    exact ⟨fun h Z => h Z.val Z.property, fun h Z hZ => h ⟨Z, hZ⟩⟩

open Classical in
def challenge {α : Type} (p : Small α → Prop) : Small α :=
  if h : ∃ z, ¬ p z then h.choose else default

lemma challenge_suffices {α : Type} (p : Small α → Prop) (h : p (challenge p)) : ∀ z, p z := by
  by_contra! hn
  unfold challenge at h
  rw [dite_eq_left hn] at h
  exact hn.choose_spec h

def forbid (s : State) : Small Token :=
  challenge fun Z => Beats (game G s.job s.pat) s.cd.val s.Q s.rs Z.val

open Classical in
def defeat (s : State) (q : Finset Token) (P : Finset Dot) : Small Dot :=
  match s.rs with
  | [] => default
  | t :: rs => challenge fun L =>
      Win (game G s.job s.pat) rs ((game G s.job s.pat).res s.cd.val t P L.val) (s.Q ∪ q)

def next (s : State) (P : Finset Dot) (L : Set Dot) : Tag :=
  match s.rs with
  | [] => s.cd
  | t :: _ => ⟨(game G s.job s.pat).res s.cd.val t P L⟩

def output : Ticket → Pool
  | .inl q => {tagAtom ⟨cand G q⟩, labAtom (dstar G q)}
  | .inr r => Sum.inl '' (forbid G r.1).val ∪ Sum.inr '' (defeat G r.1 r.2.1 r.2.2).val ∪
      {tagAtom (next G r.1 r.2.2 (defeat G r.1 r.2.1 r.2.2).val)}

lemma outputCount (r : Ticket) : (output G r).Countable := by
  cases r with
  | inl q => exact (countable_singleton _).insert _
  | inr r =>
    exact (((forbid G r.1).property.image _).union
      ((defeat G r.1 r.2.1 r.2.2).property.image _)).union (countable_singleton _)

def Closed (M : Pool) : Prop := ∀ r : Ticket, permitted M r → output G r ⊆ M

lemma finiteOptions {α : Type} {M : Set α} (h : M.Countable) :
    {F : Finset α | ∀ a ∈ F, a ∈ M}.Countable := by
  refine ((countable_ofPred_finite_subset h).preimage
    (f := fun F : Finset α => (F : Set α)) Finset.coe_injective).mono ?_
  exact fun F hF => ⟨F.finite_toSet, fun _ h => hF _ h⟩

lemma listOptions {α : Type} {M : Set α} (h : M.Countable) :
    {l : List α | ∀ a ∈ l, a ∈ M}.Countable := by
  have : Countable M := h.to_subtype
  refine (countable_range (List.map (Subtype.val : M → α))).mono fun l hl => ?_
  rw [Set.range_list_map_coe]
  exact hl

lemma queryCount {M : Pool} (h : M.Countable) : {q | QIn M q}.Countable := by
  let f (q : Query) := (q.job, q.pat, q.S, q.d)
  have hi : Injective f := by
    rintro ⟨a, b, c, d⟩ ⟨a', b', c', d'⟩ he
    simp only [f, Prod.mk.injEq] at he
    obtain ⟨rfl, rfl, rfl, rfl⟩ := he
    rfl
  refine (((stageCount h).prod ((countable_univ : (univ : Set Pattern).Countable).prod
    ((finiteOptions (tagCount h)).prod
      (finiteOptions ((tagCount h).prod (labCount h)))))).preimage hi).mono ?_
  exact fun q hq => ⟨hq.1, mem_univ _, hq.2.1, fun p hp => hq.2.2 p hp⟩

lemma stateCount {M : Pool} (h : M.Countable) : {s | SIn M s}.Countable := by
  let f (s : State) := (s.job, s.pat, s.rs, s.cd, s.Q)
  have hi : Injective f := by
    rintro ⟨a, b, c, d, e⟩ ⟨a', b', c', d', e'⟩ he
    simp only [f, Prod.mk.injEq] at he
    obtain ⟨rfl, rfl, rfl, rfl, rfl⟩ := he
    rfl
  refine (((stageCount h).prod ((countable_univ : (univ : Set Pattern).Countable).prod
    ((listOptions (tagCount h)).prod
      ((tagCount h).prod (finiteOptions (tokCount h)))))).preimage hi).mono ?_
  exact fun s hs => ⟨hs.1, mem_univ _, hs.2.1, hs.2.2.1, hs.2.2.2⟩

lemma ticketCount {M : Pool} (h : M.Countable) : {r | permitted M r}.Countable := by
  refine (((queryCount h).image Sum.inl).union
    (((stateCount h).prod ((finiteOptions (tokCount h)).prod
      (finiteOptions (dotCount h)))).image Sum.inr)).mono ?_
  rintro (q | r) hr
  · exact Or.inl ⟨q, hr, rfl⟩
  · exact Or.inr ⟨r, ⟨hr.1, hr.2.1, hr.2.2⟩, rfl⟩

lemma permitMono {M N : Pool} (h : M ⊆ N) {r : Ticket} (hr : permitted M r) : permitted N r := by
  cases r with
  | inl q =>
    exact ⟨stageMono h hr.1, fun _ ht => h (hr.2.1 _ ht), fun p hp =>
      ⟨h (hr.2.2 p hp).1, h (hr.2.2 p hp).2⟩⟩
  | inr r =>
    exact ⟨⟨stageMono h hr.1.1, fun _ ht => h (hr.1.2.1 _ ht), h hr.1.2.2.1,
      fun _ he => h (hr.1.2.2.2 _ he)⟩, fun _ he => h (hr.2.1 _ he),
      fun _ hp => h (hr.2.2 _ hp)⟩

open Classical in
lemma finitary {M : Pool} {r : Ticket} (hr : permitted M r) :
    ∃ S : Finset Atom, (S : Set Atom) ⊆ M ∧ permitted (S : Set Atom) r := by
  let st : Stage → Finset Atom := WithTop.recTopCoe ∅ (fun t => {tagAtom t})
  have stsub (j : Stage) (hj : j ∈ stages M) : (st j : Set Atom) ⊆ M := by
    induction j using WithTop.recTopCoe with
    | top => simp [st]
    | coe t =>
      intro x hx
      have : x = tagAtom t := by simpa [st] using hx
      rw [this]
      exact stageKey.mp hj
  have stmem (j : Stage) (S : Finset Atom) (h : st j ⊆ S) : j ∈ stages (S : Set Atom) := by
    induction j using WithTop.recTopCoe with
    | top => exact mem_insert _ _
    | coe t => exact stageKey.mpr (h (Finset.mem_singleton_self _))
  cases r with
  | inl q =>
    let S : Finset Atom := st q.job ∪ q.S.image tagAtom ∪ q.d.image (fun p => tagAtom p.1) ∪
      q.d.image (fun p => labAtom p.2)
    refine ⟨S, ?_, ?_⟩
    · intro x hx
      simp only [S, Finset.coe_union, Finset.coe_image, mem_union, mem_image,
        Finset.mem_coe] at hx
      rcases hx with ((h | ⟨t, ht, rfl⟩) | ⟨p, hp, rfl⟩) | ⟨p, hp, rfl⟩
      · exact stsub _ hr.1 h
      · exact hr.2.1 t ht
      · exact (hr.2.2 p hp).1
      · exact (hr.2.2 p hp).2
    · refine ⟨stmem _ _ ?_, fun t ht => ?_, fun p hp => ⟨?_, ?_⟩⟩
      · exact fun x hx => by simp [S, hx]
      · change tagAtom t ∈ S
        simp only [S, Finset.mem_union, Finset.mem_image]
        exact Or.inl (Or.inl (Or.inr ⟨t, ht, rfl⟩))
      · change tagAtom p.1 ∈ S
        simp only [S, Finset.mem_union, Finset.mem_image]
        exact Or.inl (Or.inr ⟨p, hp, rfl⟩)
      · change labAtom p.2 ∈ S
        simp only [S, Finset.mem_union, Finset.mem_image]
        exact Or.inr ⟨p, hp, rfl⟩
  | inr r =>
    obtain ⟨s, q, P⟩ := r
    let S : Finset Atom := st s.job ∪ s.rs.toFinset.image tagAtom ∪ {tagAtom s.cd} ∪
      s.Q.image Sum.inl ∪ q.image Sum.inl ∪ P.image Sum.inr
    refine ⟨S, ?_, ?_⟩
    · intro x hx
      simp only [S, Finset.coe_union, Finset.coe_image, Finset.coe_singleton, mem_union,
        mem_image, mem_singleton_iff, Finset.mem_coe, List.mem_toFinset] at hx
      rcases hx with ((((h | ⟨t, ht, rfl⟩) | rfl) | ⟨e, he, rfl⟩) | ⟨e, he, rfl⟩) | ⟨p, hp, rfl⟩
      · exact stsub _ hr.1.1 h
      · exact hr.1.2.1 t ht
      · exact hr.1.2.2.1
      · exact hr.1.2.2.2 e he
      · exact hr.2.1 e he
      · exact hr.2.2 p hp
    · refine ⟨⟨stmem _ _ ?_, fun t ht => ?_, ?_, fun e he => ?_⟩, fun e he => ?_,
        fun p hp => ?_⟩
      · exact fun x hx => by simp [S, hx]
      · change tagAtom t ∈ S
        simp only [S, Finset.mem_union, Finset.mem_image, List.mem_toFinset]
        exact Or.inl (Or.inl (Or.inl (Or.inl (Or.inr ⟨t, ht, rfl⟩))))
      · change tagAtom s.cd ∈ S
        simp only [S, Finset.mem_union, Finset.mem_singleton]
        exact Or.inl (Or.inl (Or.inl (Or.inr trivial)))
      · change Sum.inl e ∈ S
        simp only [S, Finset.mem_union, Finset.mem_image]
        exact Or.inl (Or.inl (Or.inr ⟨e, he, rfl⟩))
      · change Sum.inl e ∈ S
        simp only [S, Finset.mem_union, Finset.mem_image]
        exact Or.inl (Or.inr ⟨e, he, rfl⟩)
      · change Sum.inr p ∈ S
        simp only [S, Finset.mem_union, Finset.mem_image]
        exact Or.inr ⟨p, hp, rfl⟩

def enrich (M : Pool) : Pool := M ∪ ⋃ r ∈ {r | permitted M r}, output G r

lemma enrichCount {M : Pool} (h : M.Countable) : (enrich G M).Countable :=
  h.union ((ticketCount h).biUnion fun r _ => outputCount G r)

lemma enrichMono : Monotone (enrich G) := by
  intro M N h
  rintro x (hx | hx)
  · exact Or.inl (h hx)
  obtain ⟨r, hr, hx⟩ := mem_iUnion₂.mp hx
  exact Or.inr (mem_iUnion₂.mpr ⟨r, permitMono h hr, hx⟩)

def hull (M : Pool) := ⋃ n : ℕ, (enrich G)^[n] M

lemma subHull (M : Pool) : M ⊆ hull G M := fun _ h => mem_iUnion.mpr ⟨0, h⟩

lemma monoHull : Monotone (hull G) :=
  fun _ _ h => iUnion_mono fun n => ((enrichMono G).iterate n) h

lemma countHull {M : Pool} (h : M.Countable) : (hull G M).Countable := by
  apply countable_iUnion
  intro n
  induction n with
  | zero => exact h
  | succ n ih =>
    rw [iterate_succ_apply']
    exact enrichCount G ih

lemma closedHull (M : Pool) : Closed G (hull G M) := by
  let L (n : ℕ) := (enrich G)^[n] M
  have hL : Monotone L := monotone_nat_of_le_succ fun n => by
    unfold L
    rw [iterate_succ_apply']
    exact subset_union_left
  intro r hr
  obtain ⟨S, hs, hp⟩ := finitary hr
  obtain ⟨I, hI, hi⟩ := finite_subset_iUnion S.finite_toSet (show ↑S ⊆ ⋃ n, L n from hs)
  obtain ⟨N, hN⟩ := hI.bddAbove
  have hsub : ↑S ⊆ L N := by
    intro x hx
    obtain ⟨j, hj, hx⟩ := mem_iUnion₂.mp (hi hx)
    exact hL (hN hj) hx
  intro x hx
  apply mem_iUnion.mpr
  refine ⟨N + 1, ?_⟩
  rw [iterate_succ_apply']
  exact Or.inr (mem_iUnion₂.mpr ⟨r, permitMono hsub hp, hx⟩)

/-! ### Simultaneous choice of representatives -/

abbrev Gift := Finset Token × Finset Dot

abbrev Clock := Lex (Stage × ℕ)

lemma feedback {β : Type} (stamp : β → Clock) (Fn : (β → Gift) → β → Gift)
    (hf : ∀ p a b, (∀ r, stamp r < stamp p → a r = b r) → Fn a p = Fn b p) :
    ∃ a, ∀ p, a p = Fn a p := by
  classical
  let r (x y : β) := stamp x < stamp y
  have hw : WellFounded r := InvImage.wf stamp wellFounded_lt
  let step (p : β) (rec : ∀ x, r x p → Gift) :=
    Fn (fun x => if h : r x p then rec x h else (∅, ∅)) p
  let a := hw.fix (C := fun _ => Gift) step
  refine ⟨a, fun p => ?_⟩
  have he : a p = step p (fun x _ => a x) := hw.fix_eq step p
  rw [he]
  exact hf p _ _ (fun x h => dite_eq_left (show r x p from h))

/-- The data describing the representatives: an increasing family of countable closed pools,
and two columns for each winning query. -/
structure Choice (M : Pool) where
  pool : Tag → Pool
  mono : Monotone pool
  base : ∀ t, M ⊆ pool t
  small : ∀ t, (pool t).Countable
  closed : ∀ t, Closed G (pool t)
  rep : Query → Bool → ℝ
  extra : Query × Bool → Set Token
  elig : ∀ q e, QIn M q → QWin G q → rep q e ∈ playSet G q
  dem : ∀ q e, QIn M q → QWin G q → ∀ t ∈ q.S,
    (game G q.job q.pat).dem t (rep q e) ⊆ dots (pool t) ∧
      dots (pool t) ⊆ R t (upper q.pat (rep q e))
  atJob : ∀ q e, QIn M q → QWin G q → ∀ t : Tag, q.job = t →
    upper q.pat (rep q e) ∈ dots (pool t)
  fresh : ∀ q e, QIn M q → QWin G q → ∀ u ∈ (cmd G q.job q.pat (rep q e)).tags, u ∉ q.S →
    u ∉ tags M ∧ Sum.inl u ∈ extra (q, e)
  disj : ∀ i i', ∀ x, x ∈ extra i → x ∈ extra i' → i = i'
  labelled : ∀ q e, QIn M q → QWin G q → ¬ Mono G q →
    Sum.inr (ell q.job q.pat (rep q e)) ∈ extra (q, e)

lemma nd_play (q : Query) (a : ℝ) (e : Token) (h : e ∈ (game G q.job q.pat).nd a) :
    e ∈ (playGame G q).nd a := by
  classical
  unfold playGame
  split
  · exact h
  · exact Finset.mem_insert_of_mem h

lemma dem_play (q : Query) : (playGame G q).dem = (game G q.job q.pat).dem ∧
    (playGame G q).rng = (game G q.job q.pat).rng := by
  unfold playGame
  split <;> exact ⟨rfl, rfl⟩

lemma cand_of_play (q : Query) (a : ℝ) (h : a ∈ playSet G q) : a ∈ cand G q := by
  unfold playSet at h
  split at h
  · exact h.1
  · exact h

/-! The schedule. A play is a winning query together with one of two copies. Rounds are answered
in lexicographic order of stage and play number, and each answer avoids the tokens reserved by all
earlier answers. -/

abbrev Play (M : Pool) := {q : Query // QIn M q ∧ QWin G q} × Bool

abbrev Record (M : Pool) := Stage × Play G M → Gift

variable {M : Pool} (num : Play G M → ℕ)

def stamp (p : Stage × Play G M) : Clock := toLex (p.1, num p.2)

def bank (a : Record G M) (t : Tag) : Pool :=
  M ∪ ⋃ p ∈ {p : Stage × Play G M | p.1 ∈ stages M ∧ p.1 ≤ (t : Stage)},
    (Sum.inl '' (↑(a p).1 : Set Token) ∪ Sum.inr '' (↑(a p).2 : Set Dot))

def poolAt (a : Record G M) (t : Tag) : Pool := hull G (bank G a t)

def avoid (a : Record G M) (n : Clock) : Set Token :=
  toks M ∪ ⋃ p ∈ {p : Stage × Play G M | p.1 ∈ stages M ∧ stamp G num p < n},
    (↑(a p).1 : Set Token)

/-- The columns still usable after the rounds in `T`. -/
def after (a : Record G M) (i : Play G M) (T : Finset Tag) : Set ℝ :=
  {c | c ∈ playSet G i.1.val ∧ ∀ t ∈ T, (playGame G i.1.val).dem t c ⊆ ↑(a (t, i)).2 ∧
    dots (poolAt G a t) ⊆ (playGame G i.1.val).rng t c}

/-- The tokens held after the rounds in `T`. -/
def held (a : Record G M) (i : Play G M) (T : Finset Tag) : Finset Token := by
  classical exact fixed i.1.val ∪ T.biUnion fun t => (a (t, i)).1

def under (i : Play G M) (s : Stage) : Finset Tag :=
  i.1.val.S.filter fun t => (t : Stage) < s

def later (i : Play G M) (s : Stage) : List Tag :=
  (i.1.val.S.filter (fun t : Tag => s < (t : Stage))).sort (· ≤ ·)

def good (a : Record G M) (s : Stage) (i : Play G M) (x : Gift) : Prop := by
  classical
  exact (∀ e ∈ x.1, e ∉ avoid G num a (stamp G num (s, i))) ∧ ∀ L : Set Dot, L.Countable →
    ∀ t : Tag, s = t → Win (playGame G i.1.val) (later G i s)
      ((playGame G i.1.val).res (after G a i (under G i s)) t x.2 L)
      (held G a i (under G i s) ∪ x.1)

def final (a : Record G M) (i : Play G M) (c : ℝ) : Prop :=
  c ∈ after G a i (under G i i.1.val.job) ∧ ∀ e ∈ (playGame G i.1.val).nd c,
    e ∈ avoid G num a (stamp G num (i.1.val.job, i)) → e ∈ held G a i (under G i i.1.val.job)

def pick (a : Record G M) (i : Play G M) : ℝ := Classical.epsilon (final G num a i)

open Classical in
def reply (a : Record G M) (p : Stage × Play G M) : Gift :=
  if p.1 = p.2.1.val.job then
    ((playGame G p.2.1.val).nd (pick G num a p.2) \ held G a p.2 (under G p.2 p.1),
      {upper p.2.1.val.pat (pick G num a p.2)})
  else Classical.epsilon (good G num a p.1 p.2)

lemma reply_congr (p : Stage × Play G M) (a b : Record G M)
    (he : ∀ r, stamp G num r < stamp G num p → a r = b r) :
    reply G num a p = reply G num b p := by
  classical
  have early (t : Tag) (i : Play G M) (ht : (t : Stage) < p.1) :
      stamp G num (t, i) < stamp G num p := Prod.Lex.toLex_lt_toLex.mpr (Or.inl ht)
  have hpool (t : Tag) (ht : (t : Stage) < p.1) : poolAt G a t = poolAt G b t := by
    refine congrArg (hull G) (congrArg (M ∪ ·) ?_)
    refine iUnion₂_congr fun r hr => ?_
    rw [he r (Prod.Lex.toLex_lt_toLex.mpr (Or.inl (hr.2.trans_lt ht)))]
  have hav : avoid G num a (stamp G num p) = avoid G num b (stamp G num p) := by
    refine congrArg (toks M ∪ ·) ?_
    refine iUnion₂_congr fun r hr => ?_
    rw [he r hr.2]
  have hA : after G a p.2 (under G p.2 p.1) = after G b p.2 (under G p.2 p.1) := by
    ext c
    refine and_congr_right fun _ => forall₂_congr fun t ht => ?_
    have lt := (Finset.mem_filter.mp ht).2
    rw [he _ (early t p.2 lt), hpool t lt]
  have hQ : held G a p.2 (under G p.2 p.1) = held G b p.2 (under G p.2 p.1) := by
    refine congrArg (fixed p.2.1.val ∪ ·) (Finset.biUnion_congr rfl fun t ht => ?_)
    rw [he _ (early t p.2 (Finset.mem_filter.mp ht).2)]
  unfold reply
  by_cases hj : p.1 = p.2.1.val.job
  · have hfin : final G num a p.2 = final G num b p.2 := by
      have e : (p.2.1.val.job, p.2) = p := Prod.ext hj.symm rfl
      unfold final
      rw [← hj, hA, hQ]
      rw [hj, e, hav]
    simp only [ite_eq_left hj, pick, hfin, hQ]
  · have hgood : good G num a p.1 p.2 = good G num b p.1 p.2 := by
      unfold good
      rw [show stamp G num (p.1, p.2) = stamp G num p from rfl, hA, hQ, hav]
    simp only [ite_eq_right hj, hgood]

lemma below (i : Play G M) : ∀ t ∈ i.1.val.S, (t : Stage) < i.1.val.job := by
  have lem : ∀ (rs : List Tag) (B : Set ℝ) (Q : Finset Token),
      Win (playGame G i.1.val) rs B Q → B.Nonempty := by
    intro rs
    induction rs with
    | nil =>
      intro B Q h
      obtain ⟨c, hc, _⟩ := h ∅ countable_empty
      exact ⟨c, hc⟩
    | cons t rs ih =>
      intro B Q h
      obtain ⟨q, P, _, hr⟩ := h ∅ countable_empty
      obtain ⟨c, hc⟩ := ih _ _ (hr ∅ countable_empty)
      exact ⟨c, hc.1⟩
  obtain ⟨c, hc⟩ := lem _ _ _ (play_wins G _ i.1.property.2)
  have hc' := cand_of_play G _ _ hc
  intro t ht
  exact cmd_before G _ _ c t (hc'.2.1 ht)

lemma avoidCount (hM : M.Countable) [Countable (Play G M)] (a : Record G M) (n : Clock) :
    (avoid G num a n).Countable := by
  refine (tokCount hM).union (Set.Countable.biUnion ?_ fun p _ => (a p).1.countable_toSet)
  refine Set.Countable.mono ?_
    ((stageCount hM).prod (countable_univ : (univ : Set (Play G M)).Countable))
  exact fun p hp => ⟨hp.1, mem_univ _⟩

lemma bankCount (hM : M.Countable) [Countable (Play G M)] (a : Record G M) (t : Tag) :
    (bank G a t).Countable := by
  refine hM.union (Set.Countable.biUnion ?_ fun p _ =>
    ((a p).1.countable_toSet.image _).union ((a p).2.countable_toSet.image _))
  refine Set.Countable.mono ?_
    ((stageCount hM).prod (countable_univ : (univ : Set (Play G M)).Countable))
  exact fun p hp => ⟨hp.1, mem_univ _⟩

/-- Every round of every play is answered legally and keeps the play winning. -/
lemma run (hM : M.Countable) [Countable (Play G M)] (a : Record G M)
    (ha : ∀ p, a p = reply G num a p) (i : Play G M) (T : Finset Tag) (hsub : T ⊆ i.1.val.S)
    (hdown : ∀ t ∈ T, ∀ u ∈ i.1.val.S, u < t → u ∈ T) :
    Win (playGame G i.1.val) ((i.1.val.S \ T).sort (· ≤ ·)) (after G a i T) (held G a i T) ∧
      ∀ t ∈ T, ∀ e ∈ (a (t, i)).1, e ∉ avoid G num a (stamp G num (t, i)) := by
  classical
  induction T using Finset.induction_on_max with
  | empty =>
    have e1 : after G a i ∅ = playSet G i.1.val := by
      ext c
      simp [after]
    have e2 : held G a i ∅ = fixed i.1.val := by simp [held]
    rw [e1, e2, Finset.sdiff_empty]
    exact ⟨play_wins G _ i.1.property.2, fun t ht => (Finset.notMem_empty t ht).elim⟩
  | insert m T hm ih =>
    have hmS : m ∈ i.1.val.S := hsub (Finset.mem_insert_self _ _)
    have hmT : m ∉ T := fun h => lt_irrefl m (hm m h)
    have hTS : T ⊆ i.1.val.S := fun t ht => hsub (Finset.mem_insert_of_mem ht)
    obtain ⟨hw, hleg⟩ := ih hTS fun t ht u hu lt => by
      rcases Finset.mem_insert.mp (hdown t (Finset.mem_insert_of_mem ht) u hu lt) with h | h
      · exact ((h ▸ lt).trans (hm t ht)).false.elim
      · exact h
    have hu : under G i m = T := by
      ext u
      simp only [under, Finset.mem_filter, WithTop.coe_lt_coe]
      refine ⟨fun ⟨hu, lt⟩ => ?_, fun h => ⟨hTS h, hm u h⟩⟩
      rcases Finset.mem_insert.mp (hdown m (Finset.mem_insert_self _ _) u hu lt) with h | h
      · exact (lt.ne h).elim
      · exact h
    have hge (u : Tag) (hu' : u ∈ i.1.val.S) (hn : u ∉ insert m T) : m < u := by
      rcases lt_trichotomy u m with lt | eq | lt
      · exact (hn (hdown m (Finset.mem_insert_self _ _) u hu' lt)).elim
      · exact (hn (eq ▸ Finset.mem_insert_self _ _)).elim
      · exact lt
    have hlater : later G i m = (i.1.val.S \ insert m T).sort (· ≤ ·) := by
      refine congrArg (fun s : Finset Tag => s.sort (· ≤ ·)) ?_
      ext u
      simp only [Finset.mem_filter, Finset.mem_sdiff, WithTop.coe_lt_coe]
      refine ⟨fun ⟨hu', lt⟩ => ⟨hu', fun h => ?_⟩, fun ⟨hu', hn⟩ => ⟨hu', hge u hu' hn⟩⟩
      rcases Finset.mem_insert.mp h with h | h
      · exact lt.ne' h
      · exact lt_asymm lt (hm u h)
    have hsplit : (i.1.val.S \ T).sort (· ≤ ·) =
        m :: (i.1.val.S \ insert m T).sort (· ≤ ·) := by
      have e : i.1.val.S \ T = insert m (i.1.val.S \ insert m T) := by
        ext u
        simp only [Finset.mem_sdiff, Finset.mem_insert]
        constructor
        · rintro ⟨h1, h2⟩
          by_cases h : u = m
          · exact Or.inl h
          · exact Or.inr ⟨h1, not_or.mpr ⟨h, h2⟩⟩
        · rintro (rfl | ⟨h1, h2⟩)
          · exact ⟨hmS, hmT⟩
          · exact ⟨h1, fun h => h2 (Or.inr h)⟩
      rw [e]
      refine Finset.sort_insert _ (fun u hu' => ?_) (by simp)
      obtain ⟨h1, h2⟩ := Finset.mem_sdiff.mp hu'
      exact (hge u h1 h2).le
    have notjob : (m : Stage) ≠ i.1.val.job := (below G i m hmS).ne
    have ex : ∃ x, good G num a m i x := by
      rw [hsplit] at hw
      obtain ⟨q, P, hq, hr⟩ := hw _ (avoidCount G num hM a (stamp G num (m, i)))
      refine ⟨(q, P), hq, fun L hL t ht => ?_⟩
      have e : m = t := WithTop.coe_eq_coe.mp ht
      subst e
      rw [hu, hlater]
      exact hr L hL
    have spec : good G num a m i (a (m, i)) := by
      have e : a (m, i) = Classical.epsilon (good G num a m i) :=
        (ha (m, i)).trans (ite_eq_right notjob)
      rw [e]
      exact Classical.epsilon_spec ex
    refine ⟨?_, fun t ht e he => ?_⟩
    · have w := spec.2 (dots (poolAt G a m))
        (dotCount (countHull G (bankCount G hM a m))) m rfl
      rw [hu, hlater] at w
      have e1 : (playGame G i.1.val).res (after G a i T) m (a (m, i)).2 (dots (poolAt G a m)) =
          after G a i (insert m T) := by
        ext c
        simp only [Game.res, after, mem_ofPred_eq, Finset.forall_mem_insert]
        exact ⟨fun ⟨⟨h1, h2⟩, h3⟩ => ⟨h1, h3, h2⟩, fun ⟨h1, h3, h2⟩ => ⟨⟨h1, h2⟩, h3⟩⟩
      have e2 : held G a i T ∪ (a (m, i)).1 = held G a i (insert m T) := by
        simp only [held, Finset.biUnion_insert]
        rw [Finset.union_assoc, Finset.union_comm (Finset.biUnion _ _)]
      rw [e1, e2] at w
      exact w
    · rcases Finset.mem_insert.mp ht with h | h
      · subst h
        exact spec.1 e he
      · exact hleg t h e he

lemma chooseReps (hM : M.Countable) : Nonempty (Choice G M) := by
  classical
  have : Countable {q : Query // QIn M q ∧ QWin G q} :=
    ((queryCount hM).mono (fun _ h => h.1) : {q | QIn M q ∧ QWin G q}.Countable).to_subtype
  obtain ⟨num, hnum⟩ := Countable.exists_injective_nat (Play G M)
  have stamp_inj : Injective (stamp G num) := by
    rintro ⟨s, i⟩ ⟨t, j⟩ h
    have e : (s, num i) = (t, num j) := congrArg ofLex h
    obtain ⟨e₁, e₂⟩ := Prod.mk.inj e
    exact Prod.ext e₁ (hnum e₂)
  obtain ⟨a, ha⟩ := feedback (stamp G num) (reply G num) (reply_congr G num)
  have full (i : Play G M) :=
    run G num hM a ha i i.1.val.S Subset.rfl fun _ _ u hu _ => hu
  have allUnder (i : Play G M) : under G i i.1.val.job = i.1.val.S :=
    Finset.filter_true_of_mem (below G i)
  have lastSpec (i : Play G M) : final G num a i (pick G num a i) := by
    refine Classical.epsilon_spec ?_
    have w := (full i).1
    rw [Finset.sdiff_self, Finset.sort_empty] at w
    obtain ⟨c, hc, hn⟩ := w _ (avoidCount G num hM a (stamp G num (i.1.val.job, i)))
    refine ⟨c, ?_⟩
    unfold final
    rw [allUnder]
    exact ⟨hc, hn⟩
  have atLast (i : Play G M) : a (i.1.val.job, i) =
      ((playGame G i.1.val).nd (pick G num a i) \ held G a i i.1.val.S,
        {upper i.1.val.pat (pick G num a i)}) := by
    have h := (ha (i.1.val.job, i)).trans (ite_eq_left rfl)
    rwa [allUnder] at h
  have jobMem (i : Play G M) : i.1.val.job ∈ stages M := i.1.property.1.1
  have tagMem (i : Play G M) (t : Tag) (ht : t ∈ i.1.val.S) : (t : Stage) ∈ stages M :=
    stageKey.mpr (i.1.property.1.2.1 t ht)
  have paid (i : Play G M) (s : Stage) (hs : s ∈ stages M) (t : Tag) (le : s ≤ (t : Stage)) :
      ∀ p ∈ (a (s, i)).2, p ∈ dots (poolAt G a t) := fun p hp =>
    subHull G _ (Or.inr (mem_iUnion₂.mpr ⟨(s, i), ⟨hs, le⟩, Or.inr (mem_image_of_mem _ hp)⟩))
  let extra (i : Play G M) : Set Token :=
    {e | ∃ s, s ∈ stages M ∧ e ∈ (a (s, i)).1 ∧ e ∉ avoid G num a (stamp G num (s, i))}
  have reserved (i : Play G M) (e : Token) (he : e ∈ (playGame G i.1.val).nd (pick G num a i))
      (hf : e ∉ fixed i.1.val) : e ∈ extra i := by
    by_cases hQ : e ∈ held G a i i.1.val.S
    · rcases Finset.mem_union.mp hQ with h | h
      · exact (hf h).elim
      obtain ⟨t, ht, h⟩ := Finset.mem_biUnion.mp h
      exact ⟨t, tagMem i t ht, h, (full i).2 t ht e h⟩
    · refine ⟨_, jobMem i, ?_, fun hz => ?_⟩
      · rw [atLast]
        exact Finset.mem_sdiff.mpr ⟨he, hQ⟩
      · have h := (lastSpec i).2 e he hz
        rw [allUnder] at h
        exact hQ h
  have disj (i i' : Play G M) (e : Token) (h : e ∈ extra i) (h' : e ∈ extra i') : i = i' := by
    obtain ⟨s, hs, hk, hz⟩ := h
    obtain ⟨t, ht, hl, hy⟩ := h'
    rcases lt_trichotomy (stamp G num (s, i)) (stamp G num (t, i')) with c | c | c
    · exact (hy (Or.inr (mem_iUnion₂.mpr ⟨(s, i), ⟨hs, c⟩, hk⟩))).elim
    · exact congrArg Prod.snd (stamp_inj c)
    · exact (hz (Or.inr (mem_iUnion₂.mpr ⟨(t, i'), ⟨ht, c⟩, hl⟩))).elim
  let rep (q : Query) (e : Bool) : ℝ :=
    if h : QIn M q ∧ QWin G q then pick G num a (⟨q, h⟩, e) else 0
  let ex (p : Query × Bool) : Set Token :=
    {x | ∃ h : QIn M p.1 ∧ QWin G p.1, x ∈ extra (⟨p.1, h⟩, p.2)}
  have repEq (q : Query) (e : Bool) (h : QIn M q) (h' : QWin G q) :
      rep q e = pick G num a (⟨q, h, h'⟩, e) := dite_eq_left ⟨h, h'⟩
  refine ⟨{
    pool := poolAt G a
    mono := ?_
    base := fun t x hx => subHull G _ (Or.inl hx)
    small := fun t => countHull G (bankCount G hM a t)
    closed := fun t => closedHull G _
    rep := rep
    extra := ex
    elig := ?_
    dem := ?_
    atJob := ?_
    fresh := ?_
    disj := ?_
    labelled := ?_ }⟩
  · intro s t h
    apply monoHull
    rintro x (hx | hx)
    · exact Or.inl hx
    obtain ⟨p, hp, hx⟩ := mem_iUnion₂.mp hx
    exact Or.inr (mem_iUnion₂.mpr ⟨p, ⟨hp.1, hp.2.trans (WithTop.coe_le_coe.mpr h)⟩, hx⟩)
  · intro q e h h'
    rw [repEq q e h h']
    exact (lastSpec (⟨q, h, h'⟩, e)).1.1
  · intro q e h h' t ht
    rw [repEq q e h h']
    let i : Play G M := (⟨q, h, h'⟩, e)
    have c := (lastSpec i).1.2 t (by rw [allUnder]; exact ht)
    have d := dem_play G q
    refine ⟨?_, ?_⟩
    · intro p hp
      have : p ∈ (a (t, i)).2 := c.1 (by
        change p ∈ (playGame G q).dem t (pick G num a i)
        rw [d.1]
        exact hp)
      exact paid i t (tagMem i t ht) t le_rfl p this
    · refine c.2.trans ?_
      change (playGame G q).rng t (pick G num a i) ⊆ _
      rw [d.2]
      exact Subset.rfl
  · intro q e h h' t ht
    rw [repEq q e h h']
    let i : Play G M := (⟨q, h, h'⟩, e)
    have hs : (t : Stage) ∈ stages M := ht ▸ h.1
    refine paid i t hs t le_rfl _ ?_
    have e' : a ((t : Stage), i) = a (i.1.val.job, i) := by rw [show i.1.val.job = t from ht]
    rw [e', atLast]
    exact Finset.mem_singleton_self _
  · intro q e h h' u hu hS
    rw [repEq q e h h'] at hu
    let i : Play G M := (⟨q, h, h'⟩, e)
    have r : Sum.inl u ∈ extra i := by
      refine reserved i _ (nd_play G q _ _ (Finset.mem_image_of_mem _ hu)) fun hf => ?_
      obtain ⟨v, hv, e⟩ := Finset.mem_image.mp hf
      exact hS (Sum.inl.inj e ▸ hv)
    refine ⟨fun hm => ?_, ⟨⟨h, h'⟩, r⟩⟩
    obtain ⟨s, _, _, hz⟩ := r
    exact hz (Or.inl hm)
  · rintro ⟨q, e⟩ ⟨q', e'⟩ x ⟨h, hx⟩ ⟨h', hx'⟩
    have := disj _ _ x hx hx'
    exact Prod.ext (congrArg (fun z : Play G M => z.1.val) this)
      (congrArg (fun z : Play G M => z.2) this)
  · intro q e h h' hm
    rw [repEq q e h h']
    let i : Play G M := (⟨q, h, h'⟩, e)
    refine ⟨⟨h, h'⟩, reserved i _ ?_ fun hf => ?_⟩
    · change _ ∈ (playGame G q).nd (pick G num a i)
      unfold playGame
      rw [ite_eq_right hm]
      exact Finset.mem_insert_self _ _
    · obtain ⟨v, _, e⟩ := Finset.mem_image.mp hf
      exact Sum.inl_ne_inr e

/-! ### The diagonal column -/

variable {G}

open Classical in
lemma reflectWins {M : Pool} (C : Choice G M) (b : ℝ) (j : Stage)
    (k : Pattern) (rs : List Tag) (N : Pool) (A : Set ℝ) (Q : Finset Token)
    (hN : Closed G N) (hMN : M ⊆ N) (hin : SIn N ⟨j, k, rs, ⟨A⟩, Q⟩) (hb : b ∈ A)
    (hQ : ∀ u ∈ (cmd G j k b).tags, u ∈ tags N → Sum.inl u ∈ Q)
    (hrs : rs.Pairwise (· < ·))
    (hr : ∀ t ∈ rs, N ⊆ C.pool t ∧ R t (upper k b) = dots (C.pool t)) :
    Win (game G j k) rs A Q := by
  induction rs generalizing N A Q with
  | nil =>
    rw [win_iff]
    refine challenge_suffices _ ?_
    refine ⟨b, hb, fun e he hz => ?_⟩
    obtain ⟨u, hu, rfl⟩ := Finset.mem_image.mp he
    let st : State := ⟨j, k, [], ⟨A⟩, Q⟩
    have hp : permitted N (.inr (st, ∅, ∅)) := ⟨hin, by simp, by simp⟩
    exact hQ u hu (hN _ hp (Or.inl (Or.inl (mem_image_of_mem Sum.inl hz))))
  | cons t rs ih =>
    rw [win_iff]
    refine challenge_suffices _ ?_
    obtain ⟨hNt, hRt⟩ := hr t List.mem_cons_self
    let st : State := ⟨j, k, t :: rs, ⟨A⟩, Q⟩
    let q : Finset Token := ((cmd G j k b).tags.filter
      fun u => u ∈ tags (C.pool t) ∧ Sum.inl u ∉ Q).image Sum.inl
    let P : Finset Dot := ((cmd G j k b).ask.image Prod.snd).filter
      fun p => (t, p) ∈ (cmd G j k b).ask ∧ p ∈ R t (upper k b)
    have hp : permitted N (.inr (st, ∅, ∅)) := ⟨hin, by simp, by simp⟩
    refine ⟨q, P, fun e he hz => ?_, ?_⟩
    · obtain ⟨u, hu, rfl⟩ := Finset.mem_image.mp he
      obtain ⟨hu1, _, hu3⟩ := Finset.mem_filter.mp hu
      exact hu3 (hQ u hu1 (hN _ hp (Or.inl (Or.inl (mem_image_of_mem Sum.inl hz)))))
    have stin : SIn (C.pool t) st := ⟨stageMono hNt hin.1, fun s hs => hNt (hin.2.1 s hs),
      hNt hin.2.2.1, fun e he => hNt (hin.2.2.2 e he)⟩
    have qin : ∀ e ∈ q, e ∈ toks (C.pool t) := by
      intro e he
      obtain ⟨u, hu, rfl⟩ := Finset.mem_image.mp he
      exact (Finset.mem_filter.mp hu).2.1
    have hp' : permitted (C.pool t) (.inr (st, q, P)) := by
      refine ⟨stin, qin, fun p hp => ?_⟩
      rw [← hRt]
      exact (Finset.mem_filter.mp hp).2.2
    have out := C.closed t _ hp'
    have key : Win (game G j k) rs
        ((game G j k).res A t P (defeat G st q P).val) (Q ∪ q) := by
      have hD : (defeat G st q P).val ⊆ dots (C.pool t) := fun p hp =>
        out (Or.inl (Or.inr (mem_image_of_mem Sum.inr hp)))
      have hcd : (⟨(game G j k).res A t P (defeat G st q P).val⟩ : Tag) ∈ tags (C.pool t) :=
        out (Or.inr rfl)
      have hlt := List.pairwise_cons.mp hrs
      refine ih (C.pool t) _ _ (C.closed t) (C.base t) ?_ ?_ ?_ hlt.2 ?_
      · refine ⟨stin.1, fun s hs => stin.2.1 s (List.mem_cons_of_mem _ hs), hcd, fun e he => ?_⟩
        exact (Finset.mem_union.mp he).elim (stin.2.2.2 e) (qin e)
      · refine ⟨hb, ?_, hD.trans hRt.ge⟩
        rintro p ⟨h1, h2⟩
        exact Finset.mem_filter.mpr ⟨Finset.mem_image.mpr ⟨(t, p), h1, rfl⟩, h1, h2⟩
      · intro u hu hm
        by_cases h : Sum.inl u ∈ Q
        · exact Finset.mem_union_left _ h
        · exact Finset.mem_union_right _
            (Finset.mem_image_of_mem _ (Finset.mem_filter.mpr ⟨hu, hm, h⟩))
      · intro s hs
        exact ⟨C.mono (hlt.1 s hs).le, (hr s (List.mem_cons_of_mem _ hs)).2⟩
    exact challenge_suffices (fun L : Small Dot =>
      Win (game G j k) rs ((game G j k).res A t P L.val) (Q ∪ q)) key
      |> fun h L hL => h ⟨L, hL⟩

lemma tails (G : ℕ → Set Dot) (hG : ∀ N, IsOpen (G N))
    (ht : ∀ N (x : Dot), N ≤ x.lvl → x ∈ G N) : ∃ x, ∀ N, x ∈ G N := by
  classical
  let M := hull G {labAtom none}
  have hM : M.Countable := countHull G (countable_singleton _)
  have hc : Closed G M := closedHull G _
  have seed : (none : Label) ∈ labs M := subHull G _ (mem_singleton _)
  obtain ⟨C⟩ := chooseReps G hM
  let L (t : Tag) : Set Dot := dots (C.pool t)
  let I := {p : Query × Bool // QIn M p.1 ∧ QWin G p.1}
  have : Countable I := by
    have : {p : Query × Bool | QIn M p.1 ∧ QWin G p.1}.Countable := by
      refine ((queryCount hM).prod (countable_univ : (univ : Set Bool).Countable)).mono ?_
      exact fun p hp => ⟨hp.1, mem_univ _⟩
    exact this.to_subtype
  let c (i : I) : ℝ := C.rep i.val.1 i.val.2
  let g (i : I) : Cmd := cmd G i.val.1.job i.val.1.pat (c i)
  let ex (u : Tag) : Prop := ∃ i : I, u ∈ (g i).tags ∧ u ∉ i.val.1.S
  let B (t : Tag) : Proposal := (none, ⟨L t, dotCount (C.small t)⟩)
  let sp (i : I) (u : Tag) : Proposal :=
    (some (V u (upper i.val.1.pat (c i))),
      ⟨R u (upper i.val.1.pat (c i)), R_countable _ _⟩)
  let config (u : Tag) : Proposal := if h : ex u then sp h.choose u else B u
  let S : Set Tag := tags M ∪ ⋃ i, ((g i).tags : Set Tag)
  have hS : S.Countable :=
    (tagCount hM).union (countable_iUnion fun i => (g i).tags.countable_toSet)
  have hZ : (⋃ i, ((g i).excl : Set ℝ)).Countable :=
    countable_iUnion fun i => (g i).excl.countable_toSet
  obtain ⟨b, hbZ, hb⟩ := code_universal S hS config _ hZ
  have fresh (i : I) (u : Tag) (hu : u ∈ (g i).tags) (hn : u ∉ i.val.1.S) :
      u ∉ tags M ∧ Sum.inl u ∈ C.extra i.val :=
    C.fresh _ _ i.property.1 i.property.2 u hu hn
  have copies (t : Tag) (h : t ∈ tags M) : code b t = B t := by
    have hn : ¬ ex t := fun ⟨i, h1, h2⟩ => (fresh i t h1 h2).1 h
    rw [hb t (Or.inl h)]
    exact dite_eq_right hn
  have forces (i : I) (u : Tag) (hu : u ∈ (g i).tags) (hn : u ∉ i.val.1.S) :
      code b u = sp i u := by
    have h : ex u := ⟨i, hu, hn⟩
    rw [hb u (Or.inr (mem_iUnion.mpr ⟨i, hu⟩))]
    change (if h : ex u then sp h.choose u else B u) = _
    rw [dite_eq_left h]
    have e : h.choose.val = i.val := C.disj _ _ _
      (fresh _ u h.choose_spec.1 h.choose_spec.2).2 (fresh i u hu hn).2
    rw [Subtype.ext e]
  let Holds (t : Tag) : Prop := ∀ n, R t ⟨b, n⟩ = L t ∧ V t ⟨b, n⟩ ∈ labs M
  have runJob (j : Stage) (hj : j ∈ stages M) (k : Pattern) (hel : eligible G j k b)
      (prev : ∀ t ∈ tags M, (t : Stage) < j → Holds t) :
      ∃ q : Query, q.job = j ∧ q.pat = k ∧ QIn M q ∧ QWin G q ∧
        ∀ e, (⟨b, k.2⟩ : Dot) ∈ goal G j k (C.rep q e) := by
    let T := (cmd G j k b).tags.filter fun t => t ∈ tags M
    let d := T.image fun t => (t, V t (upper k b))
    let q : Query := ⟨j, k, T, d⟩
    have spec := cmdSpec G hG hel
    have hT (t : Tag) (h : t ∈ T) : t ∈ tags M := (Finset.mem_filter.mp h).2
    have hTj (t : Tag) (h : t ∈ T) : (t : Stage) < j := spec.1 t (Finset.mem_filter.mp h).1
    have hq : QIn M q := by
      refine ⟨hj, hT, fun p hp => ?_⟩
      obtain ⟨t, h, rfl⟩ := Finset.mem_image.mp hp
      exact ⟨hT t h, (prev t (hT t h) (hTj t h) _).2⟩
    have hbq : b ∈ cand G q := by
      refine ⟨hel, Finset.filter_subset _ _, fun p hp => ?_⟩
      obtain ⟨t, _, rfl⟩ := Finset.mem_image.mp hp
      rfl
    have win : QWin G q := by
      have hcode : (⟨cand G q⟩ : Tag) ∈ tags M := hc (.inl q) hq (Or.inl rfl)
      refine reflectWins C b j k _ M _ _ hc Subset.rfl ?_ hbq ?_ ?_ ?_
      · refine ⟨hj, fun t h => hT t ((Finset.mem_sort _).mp h), hcode, fun e he => ?_⟩
        obtain ⟨t, h, rfl⟩ := Finset.mem_image.mp he
        exact hT t h
      · exact fun u hu hm => Finset.mem_image_of_mem _ (Finset.mem_filter.mpr ⟨hu, hm⟩)
      · exact (Finset.sortedLT_sort T).pairwise
      · intro t h
        have h' : t ∈ T := (Finset.mem_sort _).mp h
        exact ⟨C.base t, (prev t (hT t h') (hTj t h') _).1⟩
    refine ⟨q, rfl, rfl, hq, win, fun e => ?_⟩
    have hcand := cand_of_play G q _ (C.elig q e hq win)
    have spec' := cmdSpec G hG hcand.1
    apply spec'.2.2
    refine ⟨rfl, fun h => ?_, fun t ht => ?_⟩
    · exact hbZ (mem_iUnion.mpr ⟨⟨(q, e), hq, win⟩, h⟩)
    induction t using WellFoundedLT.induction with
    | ind t ih =>
      by_cases h : t ∈ T
      · have h0 := prev t (hT t h) (hTj t h) k.2
        have hd := C.dem q e hq win t h
        refine ⟨h0.1.le.trans hd.2, fun p hp ha => h0.1.ge (hd.1 ⟨ha, hp⟩), fun hl => ?_⟩
        have e1 : V t (upper k (C.rep q e)) = V t (upper k b) :=
          hcand.2.2 _ (Finset.mem_image_of_mem (fun t => (t, V t (upper k b))) h)
        refine Eq.trans ?_ e1.symm
        change V t ⟨b, k.2⟩ = V t ⟨b, k.2 + 1⟩
        refine V_copy ?_ hl
        exact congrArg Prod.fst (copies t (hT t h))
      · have hf := forces ⟨(q, e), hq, win⟩ t ht h
        have hR : R t ⟨b, k.2⟩ = R t (upper k (C.rep q e)) := by
          refine spec'.2.1 t ht _ ⟨rfl, fun h => ?_, fun r hr => ?_⟩
            (congrArg (fun v => v.2.val) hf)
          · exact hbZ (mem_iUnion.mpr ⟨⟨(q, e), hq, win⟩, h⟩)
          · obtain ⟨hr1, hr2⟩ := Finset.mem_filter.mp hr
            exact ih r hr2 hr1
        refine ⟨hR.le, fun p hp _ => hR.ge hp, fun hl => ?_⟩
        have hl' : k.2 < (menu t).ht := by
          change k.2 + 1 ≤ _ at hl
          omega
        change V t ⟨b, k.2⟩ = V t (upper k (C.rep q e))
        rw [V_eq t ⟨b, k.2⟩]
        dsimp only
        rw [ite_eq_left hl', hf]
        rfl
  have realized (t : Tag) (htm : t ∈ tags M) : Holds t := by
    induction t using WellFoundedLT.induction with
    | ind t ih =>
      have prev : ∀ s ∈ tags M, (s : Stage) < (t : Stage) → Holds s :=
        fun s hs lt => ih s (WithTop.coe_lt_coe.mp lt) hs
      have job (n : ℕ) : ∃ q : Query, q.job = t ∧ q.pat = (0, n) ∧ QIn M q ∧ QWin G q ∧
          ∀ e, (⟨b, n⟩ : Dot) ∈ H t (upper (0, n) (C.rep q e)) :=
        runJob t (stageKey.mpr htm) (0, n) ((valid t).1 _) prev
      have hR (n : ℕ) : R t ⟨b, n⟩ = L t := by
        obtain ⟨q, hj, hp, hq, hw, hg⟩ := job n
        have hx : upper (0, n) (C.rep q false) ∈ L t := by
          have := C.atJob q false hq hw t hj
          rwa [hp] at this
        have e : (code b t).2.val = L t := congrArg (fun v => v.2.val) (copies t htm)
        exact (take (e.ge hx) (hg false)).trans e
      have hlab : lab (F t) ⟨b, (menu t).ht⟩ ∈ labs M := by
        obtain ⟨q, hj, hp, hq, hw, hg⟩ := job (menu t).ht
        rcases lab_cases (F t) ⟨b, (menu t).ht⟩ with h | ⟨i, hi, h⟩
        · rw [h]
          exact seed
        rw [h]
        have he (e : Bool) : ell q.job q.pat (C.rep q e) = some i := by
          rw [hj, hp]
          exact ell_eq ⟨_, hg e, hi⟩
        by_cases hm : Mono G q
        · have h1 := C.elig q false hq hw
          unfold playSet at h1
          rw [ite_eq_left hm] at h1
          have h2 : dstar G q ∈ labs M := hc (.inl q) hq (Or.inr rfl)
          rwa [← h1.2, he] at h2
        · have h1 := C.labelled q false hq hw hm
          have h2 := C.labelled q true hq hw hm
          rw [he] at h1 h2
          have := congrArg Prod.snd (C.disj _ _ _ h1 h2)
          exact (Bool.false_ne_true this).elim
      intro n
      refine ⟨hR n, ?_⟩
      have e : (code b t).1 = none := congrArg Prod.fst (copies t htm)
      rw [V_eq]
      dsimp only
      split
      · rw [e]
        exact hlab
      · split
        · next h =>
          rw [show (⟨b, n⟩ : Dot) = ⟨b, (menu t).ht⟩ by rw [h]]
          exact hlab
        · exact seed
  refine ⟨⟨b, 0⟩, fun N => ?_⟩
  have down (n : ℕ) (h : (⟨b, n + 1⟩ : Dot) ∈ G N) : (⟨b, n⟩ : Dot) ∈ G N := by
    obtain ⟨q, _, _, _, _, hg⟩ := runJob ⊤ (mem_insert _ _) (N, n) h
      (fun t ht _ => realized t ht)
    exact hg false
  have all (n : ℕ) : (⟨b, n⟩ : Dot) ∈ G N → (⟨b, 0⟩ : Dot) ∈ G N := by
    induction n with
    | zero => exact id
    | succ n ih => exact fun h => ih (down n h)
  exact all N (ht N _ le_rfl)

/-! ### Conclusions -/

lemma not_countablyParacompact : ¬ CountablyParacompactSpace Dot := by
  intro h
  let U : ℕ → Set Dot := fun n => {x | x.lvl < n}
  obtain ⟨𝒱, ho, hc, hl, hr⟩ := h.locallyFinite_refinement (range U) (countable_range _)
    (by
      rintro _ ⟨n, rfl⟩
      exact initialOpen n)
    (eq_univ_of_forall fun x => ⟨_, ⟨x.lvl + 1, rfl⟩, Nat.lt_succ_self _⟩)
  have idx (v : 𝒱) : ∃ n, (v : Set Dot) ⊆ U n := by
    obtain ⟨_, ⟨n, rfl⟩, h⟩ := hr v.val v.property
    exact ⟨n, h⟩
  choose n hn using idx
  let G (N : ℕ) : Set Dot := ⋃ v : {v : 𝒱 // N < n v}, (v.val : Set Dot)
  have hG (N : ℕ) : IsOpen (G N) := isOpen_iUnion fun v => ho _ v.val.property
  have ht (N : ℕ) (x : Dot) (hx : N ≤ x.lvl) : x ∈ G N := by
    have : x ∈ ⋃₀ 𝒱 := hc ▸ mem_univ _
    obtain ⟨v, hv, hxv⟩ := this
    have : x.lvl < n ⟨v, hv⟩ := hn ⟨v, hv⟩ hxv
    exact mem_iUnion.mpr ⟨⟨⟨v, hv⟩, by omega⟩, hxv⟩
  obtain ⟨x, hx⟩ := tails G hG ht
  obtain ⟨N, hN⟩ := ((hl.point_finite x).image n).bddAbove
  obtain ⟨v, hv⟩ := mem_iUnion.mp (hx N)
  have : n v.val ≤ N := hN ⟨v.val, hv, rfl⟩
  have := v.property
  omega

lemma dowker : IsDowkerSpace Dot := ⟨normal, inferInstance, not_countablyParacompact⟩

/-- There is a para-Lindelöf, collectionwise normal Dowker space. -/
public theorem proved0539 :
    PearlTopologyProceedings1.PearlNewClassicBaloghParalindelofCwnDowker :=
  ⟨Dot, layerTopology, dowker, collectionwise, paraLindelof⟩

/-- A collectionwise normal, para-Lindelöf `T₁` space need not be paracompact. -/
public theorem disproved0270 :
    ¬ SetTheoreticFlagship.RudinNormalNonparacompactParalindelofNotCwn := by
  intro h
  have hp : ParacompactSpace Dot := h Dot inferInstance normal paraLindelof collectionwise
  refine not_countablyParacompact ⟨fun U _ ho hc => ?_⟩
  obtain ⟨β, V, hV, hcov, hlf, hsub⟩ := hp.locallyFinite_refinement U (fun u => u.val)
    (fun u => ho _ u.property) (by rw [← sUnion_eq_iUnion]; exact hc)
  refine ⟨range V, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact hV i
  · rw [sUnion_range]
    exact hcov
  · exact hlf.on_range
  · rintro _ ⟨i, rfl⟩
    obtain ⟨u, hu⟩ := hsub i
    exact ⟨u.val, u.property, hu⟩

end TopologyByExample.OpenProblems.Resolved.TbeOp0270
