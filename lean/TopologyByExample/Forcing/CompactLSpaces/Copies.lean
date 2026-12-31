/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactLSpaces.Boxes
public import TopologyByExample.Forcing.CompactLSpaces.Families
public import TopologyByExample.Forcing.CompactLSpaces.Incomparable
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
import TopologyByExample.Forcing.Cardinals.Finite

/-!
# Two members of a wide family with a common point

We consider pairs of a triple `o = (d, (f, a))` as in `objects` and a finite subset of a tree
without uncountable chains. If a family of such pairs is wide, then it has a member `c` such that
the members which have a common point with `c`, and whose finite sets are incomparable with that of
`c`, form a wide family. For the proof we take a member outside a countable elementary submodel,
split its nodes into `n + 1` sequences of separated nodes, find for each of them a member with a
point there such that the finite sets are pairwise incomparable, and reflect the `n + 1` members to
the submodel by the tightness for sequences which are `n + 1` times as long. The same argument
works for a thin relation if a second thin relation bounds its predecessors by `d`. In this case
we reflect `n * d + 1` members whose finite sets are pairwise free for the second relation.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel Runs SubOstaszewski Approximation PPointLimit TreePoset

local notation "Seqs" => finSeqs ZFSet.omega

/-- Nodes which split and are tight, and a tree without uncountable chains. -/
structure IsCopyData (V : Set ZFSet.{u}) [TransitiveModel V] (S T R : ZFSet.{u}) : Prop where
  nodes : IsSplittingNodes V S
  tree : IsThinTree V T R
  tight : ∀ b ∈ aleph1In V, IsTight V Seqs (objects V S b) (lefts V S b) (rights V S b)

/-- Data for the common point argument with two thin relations. -/
structure IsCopySystem (V : Set ZFSet.{u}) [TransitiveModel V] (S T R : ZFSet.{u}) : Prop where
  nodes : IsSplittingNodes V S
  tree : IsThinRelation V T R
  tight : ∀ b ∈ aleph1In V, IsTight V Seqs (objects V S b) (lefts V S b) (rights V S b)
  bound : ∃ R' d, IsThinRelation V T R' ∧ BoundsPredecessors T R R' d

/-- On a tree take the same order for both relations. -/
theorem IsCopyData.system {V : Set ZFSet.{u}} [TransitiveModel V] {S T R : ZFSet.{u}}
    (h : IsCopyData V S T R) : IsCopySystem V S T R :=
  ⟨h.nodes, h.tree.thinRelation, h.tight, R, 1, h.tree.thinRelation, h.tree.boundsPredecessors⟩

/-- A family of pairs of a triple over the stem `(b, v)` and a subset of `T` with at most `n`
elements. -/
structure IsFamily (V : Set ZFSet.{u}) [TransitiveModel V] (S T b v F : ZFSet.{u}) (n : ℕ) :
    Prop where
  mem : F ∈ V
  sub : F ⊆ ZFSet.prod (objects V S b) (powersetIn V T)
  stem : ∀ o ρ, ZFSet.pair o ρ ∈ F → Tr (rights V S b) o b v
  card : ∀ o ρ, ZFSet.pair o ρ ∈ F → {x | x ∈ ρ}.encard ≤ n

/-- The triple `i` and the first part of `e` have a common point. -/
@[expose] def MeetsFst (V : Set ZFSet.{u}) [TransitiveModel V] (S T b v i e : ZFSet.{u}) : Prop :=
  ∃ o ∈ objects V S b, ∃ ρ ∈ powersetIn V T, e = ZFSet.pair o ρ ∧ Meets V S b v i o

/-- The triples in `i` and `e` have a common point, and the finite sets are incomparable. -/
@[expose] def Linked (V : Set ZFSet.{u}) [TransitiveModel V] (S T R b v i e : ZFSet.{u}) : Prop :=
  ∃ o ∈ objects V S b, ∃ ρ ∈ powersetIn V T, i = ZFSet.pair o ρ ∧ ∃ o' ∈ objects V S b,
    ∃ ρ' ∈ powersetIn V T, e = ZFSet.pair o' ρ' ∧ Meets V S b v o o' ∧ Free R ρ ρ'

/-- The part of `g` with number `j` fits below the first part of `e`. -/
@[expose] def PartFits (V : Set ZFSet.{u}) [TransitiveModel V] (S T b : ZFSet.{u}) (m j : ℕ)
    (e g : ZFSet.{u}) : Prop :=
  ∃ o ∈ objects V S b, ∃ ρ ∈ powersetIn V T, e = ZFSet.pair o ρ ∧ ∃ d ∈ aleph1In V, ∃ f ∈ Seqs,
    ∃ a ∈ finSets V, g = ZFSet.pair d (ZFSet.pair f a) ∧ ∃ t ∈ Seqs, IsPart m j f t ∧
      FitsBox V S b d t a o

/-- The second parts of two pairs are incomparable. -/
@[expose] def FreeSnd (V : Set ZFSet.{u}) [TransitiveModel V] (S T R b e e' : ZFSet.{u}) : Prop :=
  ∀ o ∈ objects V S b, ∀ ρ ∈ powersetIn V T, ∀ o' ∈ objects V S b, ∀ ρ' ∈ powersetIn V T,
    e = ZFSet.pair o ρ → e' = ZFSet.pair o' ρ' → Free R ρ ρ'

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S T R F G θ K b c d e h o t v x γ ρ : ZFSet.{u}}
  {m n N : ℕ} {r w z : ℕ → ℕ}

/-- For each sequence of nodes at `d` after `e` which are separated up to `b`, and each finite set
`a`, there are `N` triples whose sequences agree with the given one on `a` and up to `b` and have
nodes which are all separated from each other by a finite set of ordinals up to `e`. -/
private def Raises (V : Set ZFSet.{u}) [TransitiveModel V] (S b e : ZFSet.{u}) (N : ℕ) : Prop :=
  ∀ d ∈ aleph1In V, e ∈ d → ∀ (m : ℕ) (r : ℕ → ℕ), Apart V S b d (tup m r) →
    ∀ a ∈ finSets V, (∀ x ∈ a, x ∈ d ∨ x = d) → ∃ h ∈ aleph1In V, d ∈ h ∧ ∃ s : ℕ → ℕ → ℕ,
      ∃ g ∈ finSets V, (∀ x ∈ g, x ∈ e ∨ x = e) ∧ (∀ j < N,
        ZFSet.pair h (ZFSet.pair (tup m (s j)) (a ∪ g)) ∈ objects V S b ∧
          (∀ i, ∀ x ∈ aleph1In V, x ∈ b ∨ x = b → Same S h (zfNat (s j i)) d (zfNat (r i)) x) ∧
            ∀ i, ∀ x ∈ a, Same S h (zfNat (s j i)) d (zfNat (r i)) x) ∧
        ∀ j < N, ∀ j' < N, ∀ i < m, ∀ i' < m, (j, i) ≠ (j', i') →
          ∃ x ∈ g, ¬ Same S h (zfNat (s j i)) h (zfNat (s j' i')) x

private theorem exists_raises (hS : IsSplittingNodes V S) (hb : b ∈ aleph1In V) (N : ℕ) :
    ∃ e ∈ aleph1In V, (b ∈ e ∨ b = e) ∧ Raises V S b e N := by
  have ho := isOrdinal_aleph1In (M := V)
  obtain ⟨e, he, hbe, hsp⟩ := hS.exists_spread hb N
  refine ⟨e, he, hbe, fun d hd hed m r hap a ha had ↦ ?_⟩
  obtain ⟨s, g, hg, hge, hsr, hsg⟩ := hsp d hd hed m r hap a ha had
  obtain ⟨h, hh, hdh, -⟩ := exists_above (empty_mem V) isCountableIn_empty hd
  choose s' hs' using fun j ↦ hS.exists_lift hh (.inl hdh) (s j)
  have hdt := (ho.mem hd).isTransitive
  have hht := (ho.mem hh).isTransitive
  have hbd {x} (hx : x ∈ b ∨ x = b) : x ∈ d := by
    have hxe : x ∈ e ∨ x = e := by
      rcases hbe with h' | rfl
      · rcases hx with hx | rfl
        exacts [.inl ((ho.mem he).isTransitive.mem_trans hx h'), .inl h']
      · exact hx
    rcases hxe with h' | rfl
    exacts [hdt.mem_trans h' hed, hed]
  have hgd x (hx : x ∈ g) : x ∈ d := by
    rcases hge x hx with h' | rfl
    exacts [hdt.mem_trans h' hed, hed]
  have hle {x} (hx : x ∈ d ∨ x = d) : x ∈ h := by
    rcases hx with h' | rfl
    exacts [hht.mem_trans h' hdh, hdh]
  have hs'b j (hj : j < N) i x (hx : x ∈ aleph1In V) (hxb : x ∈ b ∨ x = b) :
      Same S h (zfNat (s' j i)) d (zfNat (r i)) x :=
    (hs' j i x hx (.inl (hbd hxb))).trans ((hsr j hj i).1 x hx hxb)
  refine ⟨h, hh, hdh, s', g, hg, hge, fun j hj ↦ ⟨mem_objects.mpr ⟨hh, tup_mem _ _,
    union_mem_finSets ha hg, .inl (hle (.inl (hbd (.inr rfl)))), fun x hx ↦ .inl (hle ?_),
      hap.of_agree fun i _ ↦ hs'b j hj i⟩, hs'b j hj, fun i x hx ↦ (hs' j i x
        ((mem_finSets.mp ha).1 hx) (had x hx)).trans ((hsr j hj i).2 x hx)⟩,
    fun j hj j' hj' i hi i' hi' hne ↦ ?_⟩
  · exact (ZFSet.mem_union.mp hx).elim (had x ·) fun h ↦ .inl (hgd x h)
  · obtain ⟨x, hx, h'⟩ := hsg j hj j' hj' i hi i' hi' hne
    have h1 k l := hs' k l x ((mem_finSets.mp hg).1 hx) (.inl (hgd x hx))
    exact ⟨x, hx, fun h'' ↦ h' ((h1 j i).symm.trans (h''.trans (h1 j' i')))⟩

namespace IsCopySystem

/-- The approximation system over `b`. -/
theorem approx (hD : IsCopySystem V S T R) (hb : b ∈ aleph1In V) :
    IsApprox V Seqs (objects V S b) (listing V S b) (lefts V S b) (rights V S b) :=
  isApprox hD.nodes.mem (TransitiveModel.trans aleph1In_mem hb) hD.nodes.coherent

section Definable

variable (hD : IsCopySystem V S T R) (hb : b ∈ aleph1In V)
include hD hb

private theorem definable_meets (hv : v ∈ V) : Definable2 V (Meets V S b v) := by
  have hL := definable_tr (hD.approx hb).left_mem
  have hR := definable_tr (hD.approx hb).right_mem
  have hW := aleph1In_mem (M := V)
  have hs := natSeqs_mem (V := V)
  have h0 := empty_mem V
  have hbV := TransitiveModel.trans hW hb
  unfold Meets Stem
  zfdef [hL, hR]

theorem definable_meetsFst (hv : v ∈ V) : Definable2 V (MeetsFst V S T b v) := by
  have h := hD.definable_meets hb hv
  have hO := (hD.approx hb).obj_mem
  have hP := powersetIn_mem hD.tree.mem
  unfold MeetsFst
  zfdef [h]

theorem definable_linked (hv : v ∈ V) : Definable2 V (Linked V S T R b v) := by
  have h := hD.definable_meets hb hv
  have hO := (hD.approx hb).obj_mem
  have hP := powersetIn_mem hD.tree.mem
  have hR := hD.tree.rel_mem
  unfold Linked Free
  zfdef [h]

theorem definable_partFits (m j : ℕ) : Definable2 V (PartFits V S T b m j) := by
  have hL := definable_tr (hD.approx hb).left_mem
  have hO := (hD.approx hb).obj_mem
  have hP := powersetIn_mem hD.tree.mem
  have hW := aleph1In_mem (M := V)
  have hs := natSeqs_mem (V := V)
  have hF := finSets_mem (N := V)
  have hω := omega_mem (M := V)
  have ht : tup m (fun i ↦ j * m + i) ∈ V := TransitiveModel.trans hs (tup_mem _ _)
  unfold PartFits IsPart FitsBox
  generalize tup m (fun i ↦ j * m + i) = σ at ht
  zfdef [hL]

theorem definable_freeSnd {Q : ZFSet.{u}} (hQ : Q ∈ V) : Definable2 V (FreeSnd V S T Q b) := by
  have hO := (hD.approx hb).obj_mem
  have hP := powersetIn_mem hD.tree.mem
  unfold FreeSnd Free
  zfdef

end Definable

/-- The set of ordinals and elements of the tree. -/
private theorem base_mem (hD : IsCopySystem V S T R) : aleph1In V ∪ T ∈ V :=
  union_mem aleph1In_mem hD.tree.mem

private theorem sub_base (hD : IsCopySystem V S T R)
    (hF : F ⊆ ZFSet.prod (objects V S b) (powersetIn V T)) :
    F ⊆ ZFSet.prod (ZFSet.prod (aleph1In V ∪ T) (ZFSet.prod Seqs (finSets V)))
      (powersetIn V (aleph1In V ∪ T)) := fun x hx ↦ by
  obtain ⟨o, ho, ρ, hρ, rfl⟩ := ZFSet.mem_prod.mp (hF hx)
  obtain ⟨d, f, a, rfl⟩ := exists_of_mem_objects ho
  obtain ⟨hd, hf, ha, -⟩ := mem_objects.mp ho
  obtain ⟨hρ, hρT⟩ := (mem_powersetIn hD.tree.mem).mp hρ
  exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_union.mpr (.inl hd),
    ZFSet.pair_mem_prod.mpr ⟨hf, ha⟩⟩, (mem_powersetIn hD.base_mem).mpr ⟨hρ, fun _ h ↦
      ZFSet.mem_union.mpr (.inr (hρT h))⟩⟩

/-- Sections with a member avoiding a submodel are wide. -/
theorem exists_wide_code (hD : IsCopySystem V S T R) (hFV : F ∈ V)
    (hF : F ⊆ ZFSet.prod (objects V S b) (powersetIn V T)) {I : ZFSet.{u}} (hI : I ∈ V)
    {P : ZFSet.{u} → ZFSet.{u} → Prop} (hP : Definable2 V P) :
    ∃ B ∈ V, ∀ θ K, Model V θ K → B ∈ K → ∀ i ∈ K, i ∈ I → ∀ d q a,
      ZFSet.pair (ZFSet.pair d q) a ∈ F → P i (ZFSet.pair (ZFSet.pair d q) a) → d ∉ K →
        (∀ x ∈ a, x ∉ K) → WideFam V (ZFSet.sep (P i) F) :=
  CompactLSpaces.exists_wide_code hI hD.base_mem (prod_mem natSeqs_mem finSets_mem) hFV
    (hD.sub_base hF) hP

/-- Countable ordinals outside a submodel are not smaller than its height. -/
theorem _root_.TopologyByExample.Forcing.CompactLSpaces.height_le (hK : Model V θ K)
    (hd : d ∈ aleph1In V) (hdK : d ∉ K) :
    Model.height V K ∈ d ∨ Model.height V K = d := by
  have ho := isOrdinal_aleph1In (M := V)
  rcases (ho.mem hK.height_mem).mem_trichotomous (ho.mem hd) with h | h | h
  exacts [.inl h, .inr h, (hdK (ZFSet.mem_inter.mp h).1).elim]

/-- **Members with points in a box.** Let a member of the family avoid a suitable countable
elementary submodel, and let it have a common point with a triple at that point. Then the members
which have a common point with this triple form a wide family. -/
theorem exists_meets_code (hD : IsCopySystem V S T R) (hb : b ∈ aleph1In V)
    (hF : IsFamily V S T b (tup m w) F n) : ∃ l : List ZFSet.{u}, (∀ x ∈ l, x ∈ V) ∧
      ∀ θ K, Model V θ K → (∀ x ∈ l, x ∈ K) → ∀ d q ρ, ZFSet.pair (ZFSet.pair d q) ρ ∈ F →
        d ∉ K → (∀ x ∈ ρ, x ∉ K) → ∀ h z a, ZFSet.pair h (ZFSet.pair (tup m z) a) ∈
          objects V S b → Stem V S b (tup m w) h (tup m z) →
            Tr (lefts V S b) (ZFSet.pair d q) h (tup m z) → WideFam V (ZFSet.sep
              (MeetsFst V S T b (tup m w) (ZFSet.pair h (ZFSet.pair (tup m z) a))) F) := by
  have ho := isOrdinal_aleph1In (M := V)
  have hA := hD.approx hb
  have hM := hD.definable_meetsFst hb (TransitiveModel.trans natSeqs_mem (tup_mem m w))
  obtain ⟨E, hE, hmE⟩ := exists_not_wide_set hA.obj_mem hD.base_mem
    (prod_mem natSeqs_mem finSets_mem) hF.mem (hD.sub_base hF.sub) hM
  obtain ⟨B, hB, hBw⟩ := hD.exists_wide_code hF.mem hF.sub hA.obj_mem hM
  refine ⟨[E, B, Seqs, objects V S b, listing V S b, lefts V S b, rights V S b], by
    simp [hE, hB, hA.label_mem, hA.obj_mem, hA.list_mem, hA.left_mem, hA.right_mem],
    fun θ K hK hl d q ρ hc hdK hρK h z a hO hst hL ↦ ?_⟩
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hl
  obtain ⟨hEK, hBK, h1, h2, h3, h4, h5⟩ := hl
  by_contra hw
  have hOE := (hmE _).mpr ⟨hO, hw⟩
  obtain ⟨hcO, hcP⟩ := ZFSet.pair_mem_prod.mp (hF.sub hc)
  have hh := (stem_tup.mp hst).2.1
  have hdh : d ∈ h := by
    obtain ⟨_, _, _, _, he, -⟩ := exists_form hcO
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ((tr_lefts hcO).mp hL).2.2.1
  have hd := ho.isTransitive.mem_trans hdh hh
  have hδh : Model.height V K ∈ h := by
    rcases height_le hK hd hdK with h' | h'
    exacts [(ho.mem hh).isTransitive.mem_trans h' hdh, h' ▸ hdh]
  obtain ⟨y, hy⟩ := hD.nodes.exists_drop hh (.inl hδh) z
  obtain ⟨o, hoE, hoK, hoL⟩ := hA.reflect hK h1 h2 h3 h4 h5 hEK
    (fun o ho ↦ ((hmE o).mp ho).1) (hD.tight b hb E hE fun o ho ↦ ((hmE o).mp ho).1)
    (tup_mem m y) ⟨_, hOE, (tr_rights_tup hO).mpr ⟨hK.height_mem, .inl hδh, fun i _ ↦ hy i⟩⟩
  obtain ⟨hoO, hoW⟩ := (hmE o).mp hoE
  exact hoW (hBw θ K hK hBK o hoK hoO d q ρ hc ⟨_, hcO, _, hcP, rfl, h, hh, _, tup_mem _ _, hst,
    lefts_lift hoL hh (.inl hδh) hy, hL⟩ hdK hρK)

/-- **Separated copies with members in their boxes.** Let the members with a common point with one
of `N` triples at `h` be wide families. Then there are members `(o j, ρ j)` with pairwise
incomparable finite sets, and points at one ordinal which are approximated by `o j` and by the
triple with number `j`. -/
private theorem exists_members (hD : IsCopySystem V S T R) (hb : b ∈ aleph1In V)
    {Q : ZFSet.{u}} (hQ : IsThinRelation V T Q)
    (hF : IsFamily V S T b (tup m w) F n) (g : Fin N → ZFSet.{u})
    (hg : ∀ j, WideFam V (ZFSet.sep (MeetsFst V S T b (tup m w) (g j)) F)) :
    ∃ (H : ZFSet.{u}) (o ρ : Fin N → ZFSet.{u}) (z : Fin N → ℕ → ℕ), H ∈ aleph1In V ∧
      (∀ j, ZFSet.pair (o j) (ρ j) ∈ F ∧ Stem V S b (tup m w) H (tup m (z j)) ∧
        Tr (lefts V S b) (g j) H (tup m (z j)) ∧ Tr (lefts V S b) (o j) H (tup m (z j))) ∧
      ∀ i j, i ≠ j → Free Q (ρ i) (ρ j) := by
  have hM := hD.definable_meetsFst hb (TransitiveModel.trans natSeqs_mem (tup_mem m w)) (T := T)
  have hO := (hD.approx hb).obj_mem
  have hPT := powersetIn_mem hD.tree.mem
  have hFV := hF.mem
  let Y (j) := ZFSet.sep (fun ρ ↦ ∃ o ∈ objects V S b, ∃ e ∈ F, e = ZFSet.pair o ρ ∧
    MeetsFst V S T b (tup m w) (g j) e) (powersetIn V T)
  -- the triples belong to the model, since they have points
  have hgV j : g j ∈ V := by
    obtain ⟨d, q, a, ha, -⟩ := hg j ∅ (empty_mem V) isCountableIn_empty
    obtain ⟨-, o, -, ρ, -, -, h, -, t, -, -, hL, -⟩ := ZFSet.mem_sep.mp ha
    exact TransitiveModel.trans hO (mem_of_lefts hL).1
  obtain ⟨ρ, hρ, hρf⟩ := hQ.exists_free (n := n) Y (fun j ↦ by
      have := hgV j
      exact sep_mem_of_definable (by zfdef [hM]) hPT) (fun j Q hQ hQc ↦ by
      obtain ⟨d, q, a, ha, -, haQ⟩ := hg j Q hQ hQc
      obtain ⟨haF, h⟩ := ZFSet.mem_sep.mp ha
      obtain ⟨h1, h2⟩ := ZFSet.pair_mem_prod.mp (hF.sub haF)
      exact ⟨a, ZFSet.mem_sep.mpr ⟨h2, _, h1, _, haF, rfl, h⟩, haQ⟩) fun j a ha ↦ by
      obtain ⟨haP, o, -, _, he, rfl, -⟩ := ZFSet.mem_sep.mp ha
      exact ⟨((mem_powersetIn hD.tree.mem).mp haP).2, hF.card _ _ he⟩
  have key j : ∃ o h z, h ∈ aleph1In V ∧ ZFSet.pair o (ρ j) ∈ F ∧
      Stem V S b (tup m w) h (tup m z) ∧ Tr (lefts V S b) (g j) h (tup m z) ∧
        Tr (lefts V S b) o h (tup m z) := by
    obtain ⟨-, o, -, _, he, rfl, o', -, ρ', -, he', h, hh, t, -, hst, h1, h2⟩ :=
      ZFSet.mem_sep.mp (hρ j)
    obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he'
    obtain ⟨z, rfl⟩ := hst.exists_tup
    exact ⟨o, h, z, hh, he, hst, h1, h2⟩
  choose o h z hh ho hst hL hL' using key
  obtain ⟨H, hH, hhH⟩ := exists_bound h hh
  choose z' hz' using fun j ↦ hD.nodes.exists_lift hH (hhH j) (z j)
  exact ⟨H, o, ρ, z', hH, fun j ↦ ⟨ho j, (hst j).lift hH (hhH j) (hz' j),
    lefts_lift (hL j) hH (hhH j) (hz' j), lefts_lift (hL' j) hH (hhH j) (hz' j)⟩, hρf⟩

/-- Finitely many sequences are the parts of one sequence. -/
private theorem exists_join (z : Fin N → ℕ → ℕ) : ∃ x : ℕ → ℕ,
    (∀ j : Fin N, ∀ i < m, x (j * m + i) = z j i) ∧
      ∀ i < N * m, ∃ j : Fin N, ∃ i' < m, i = j * m + i' := by
  refine ⟨fun i ↦ if h : i / m < N then z ⟨i / m, h⟩ (i % m) else 0, fun j i hi ↦ ?_,
    fun i hi ↦ ?_⟩
  · have hm : 0 < m := (Nat.zero_le i).trans_lt hi
    have h1 : (j * m + i) / m = j := by
      rw [Nat.mul_comm, Nat.mul_add_div hm, Nat.div_eq_of_lt hi, Nat.add_zero]
    have h2 : (j * m + i) % m = i := by
      rw [Nat.mul_comm, Nat.mul_add_mod, Nat.mod_eq_of_lt hi]
    simp only [h1, h2, j.isLt, dite_true]
  · have hm : 0 < m := Nat.pos_of_ne_zero fun h ↦ by simp [h] at hi
    exact ⟨⟨i / m, (Nat.div_lt_iff_lt_mul hm).mpr hi⟩, i % m, Nat.mod_lt _ hm, by
      rw [Nat.mul_comm]
      exact (Nat.div_add_mod i m).symm⟩

/-- **Separated points of a member.** Let a member `c` of the family avoid a suitable submodel. Then
there are `N + 1` sequences of nodes at an ordinal `H`, which are points of `c` and of members of
the family with pairwise incomparable finite sets, and whose nodes are all separated from each other
up to `e`. -/
private theorem exists_points (hD : IsCopySystem V S T R) (hb : b ∈ aleph1In V)
    {Q : ZFSet.{u}} (hQ : IsThinRelation V T Q)
    (hF : IsFamily V S T b (tup m w) F n) (hK : Model V θ K) (he : e ∈ aleph1In V) (heK : e ∈ K)
    (hsp : Raises V S b e (N + 1)) (hbox : ∀ d q ρ, ZFSet.pair (ZFSet.pair d q) ρ ∈ F →
      d ∉ K → (∀ x ∈ ρ, x ∉ K) → ∀ h z a, ZFSet.pair h (ZFSet.pair (tup m z) a) ∈
        objects V S b → Stem V S b (tup m w) h (tup m z) →
          Tr (lefts V S b) (ZFSet.pair d q) h (tup m z) → WideFam V (ZFSet.sep
            (MeetsFst V S T b (tup m w) (ZFSet.pair h (ZFSet.pair (tup m z) a))) F))
    {q : ZFSet.{u}} (hc : ZFSet.pair (ZFSet.pair d q) ρ ∈ F) (hdK : d ∉ K)
    (hρK : ∀ x ∈ ρ, x ∉ K) :
    ∃ (H : ZFSet.{u}) (o ρ' : Fin (N + 1) → ZFSet.{u}) (z : Fin (N + 1) → ℕ → ℕ),
      H ∈ aleph1In V ∧ Model.height V K ∈ H ∧ (∀ j, ZFSet.pair (o j) (ρ' j) ∈ F ∧
        Stem V S b (tup m w) H (tup m (z j)) ∧ Tr (lefts V S b) (o j) H (tup m (z j)) ∧
          Tr (lefts V S b) (ZFSet.pair d q) H (tup m (z j))) ∧
      (∀ i j, i ≠ j → Free Q (ρ' i) (ρ' j)) ∧ ∀ (j j' : Fin (N + 1)), ∀ i < m, ∀ i' < m,
        (j, i) ≠ (j', i') → ∃ x ∈ aleph1In V, (x ∈ e ∨ x = e) ∧
          ¬ Same S H (zfNat (z j i)) H (zfNat (z j' i')) x := by
  have ho := isOrdinal_aleph1In (M := V)
  obtain ⟨hcO, -⟩ := ZFSet.pair_mem_prod.mp (hF.sub hc)
  obtain ⟨d', m', r, a, hform, hd, ha, -, had, hap⟩ := exists_form hcO
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hform
  have hcR := hF.stem _ _ hc
  obtain rfl := (length_eq hcO).2 hcR
  obtain ⟨-, -, hrw⟩ := (tr_rights_tup hcO).mp hcR
  have hδd := height_le hK hd hdK
  have hed : e ∈ d := by
    have h := mem_height heK he
    rcases hδd with h' | h'
    exacts [(ho.mem hd).isTransitive.mem_trans h h', h' ▸ h]
  obtain ⟨h, hh, hdh, s, g, hg, hge, hs, hsg⟩ := hsp d hd hed m' r hap a ha had
  obtain ⟨H, o, ρ', z, hH, hz, hρf⟩ := hD.exists_members hb hQ hF
    (fun j : Fin (N + 1) ↦ ZFSet.pair h (ZFSet.pair (tup m' (s j)) (a ∪ g))) fun j ↦
      have hj := hs j j.isLt
      have hO := mem_objects.mp hj.1
      hbox _ _ _ hc hdK hρK h (s j) _ hj.1 (stem_tup.mpr ⟨hb, hh, hO.2.2.2.1, hO.2.2.2.2.2,
        fun i hi x hx hxb ↦ (hj.2.1 i x hx hxb).trans (hrw i hi x hx hxb)⟩)
        ((tr_lefts_tup hcO).mpr ⟨hh, hdh, fun i _ x hx ↦ hj.2.2 i x hx⟩)
  have hzs (j : Fin (N + 1)) := (tr_lefts_tup (hs j.val j.isLt).1).mp (hz j).2.2.1
  have hdH : d ∈ H := (ho.mem hH).isTransitive.mem_trans hdh (hzs 0).2.1
  refine ⟨H, o, ρ', z, hH, ?_, fun j ↦ ⟨(hz j).1, (hz j).2.1, (hz j).2.2.2, ?_⟩, hρf,
    fun j j' i hi i' hi' hne ↦ ?_⟩
  · rcases hδd with h' | h'
    exacts [(ho.mem hH).isTransitive.mem_trans h' hdH, h' ▸ hdH]
  · exact (tr_lefts_tup hcO).mpr ⟨hH, hdH, fun i hi x hx ↦ ((hzs j).2.2 i hi x
      (ZFSet.mem_union.mpr (.inl hx))).trans ((hs j j.isLt).2.2 i x hx)⟩
  · obtain ⟨x, hx, hxs⟩ := hsg j j.isLt j' j'.isLt i hi i' hi' fun h' ↦ hne (by
      obtain ⟨h1, h2⟩ := Prod.mk.inj h'
      rw [h2, Fin.ext h1])
    have hxg {a : ZFSet.{u}} : x ∈ a ∪ g := ZFSet.mem_union.mpr (.inr hx)
    exact ⟨x, (mem_finSets.mp hg).1 hx, hge x hx, fun h' ↦ hxs
      (((hzs j).2.2 i hi x hxg).symm.trans (h'.trans ((hzs j').2.2 i' hi' x hxg)))⟩

/-- **One long sequence.** Finitely many separated sequences at `H` which are points of members of
the family are the parts of one triple over `e`. -/
private theorem exists_long (hF : F ⊆ ZFSet.prod (objects V S b)
    (powersetIn V T)) {H : ZFSet.{u}} (hH : H ∈ aleph1In V) (heH : e ∈ H)
    {o ρ' : Fin N → ZFSet.{u}} {z : Fin N → ℕ → ℕ} (hz : ∀ j, ZFSet.pair (o j) (ρ' j) ∈ F ∧
      Tr (lefts V S b) (o j) H (tup m (z j))) (hρf : ∀ i j, i ≠ j → Free R (ρ' i) (ρ' j))
    (hsep : ∀ (j j' : Fin N), ∀ i < m, ∀ i' < m, (j, i) ≠ (j', i') → ∃ x ∈ aleph1In V,
      (x ∈ e ∨ x = e) ∧ ¬ Same S H (zfNat (z j i)) H (zfNat (z j' i')) x) :
    ∃ X a, (∀ j : Fin N, ∀ i < m, X (j * m + i) = z j i) ∧
      ZFSet.pair H (ZFSet.pair (tup (N * m) X) a) ∈ objects V S e ∧
        ∃ c : Fin N → ZFSet.{u}, Chosen F (PartFits V S T b m) (FreeSnd V S T R b)
          (ZFSet.pair H (ZFSet.pair (tup (N * m) X) a)) c := by
  have ho := isOrdinal_aleph1In (M := V)
  -- one long sequence of separated nodes
  obtain ⟨X, hX, hXi⟩ := exists_join (m := m) z
  have hform j : ∃ a' ∈ finSets V, (∀ x ∈ a', x ∈ H) ∧ ∃ d' ∈ aleph1In V, ∃ f' ∈ Seqs,
      o j = ZFSet.pair d' (ZFSet.pair f' a') := by
    have hoO := (mem_of_lefts (hz j).2).1
    obtain ⟨d', m, r', a', hoj, hd', ha', -, had', -⟩ := exists_form hoO
    refine ⟨a', ha', fun x hx ↦ ?_, d', hd', _, tup_mem _ _, hoj⟩
    have hdH := ((tr_lefts (hoj ▸ hoO)).mp (hoj ▸ (hz j).2)).2.2.1
    rcases had' x hx with h' | rfl
    exacts [(ho.mem hH).isTransitive.mem_trans h' hdH, hdH]
  choose A hAf hAH hAo using hform
  obtain ⟨Â, hÂ, hÂA⟩ := exists_union A hAf
  have hÔ : ZFSet.pair H (ZFSet.pair (tup (N * m) X) Â) ∈ objects V S e := by
    refine mem_objects.mpr ⟨hH, tup_mem _ _, hÂ, .inl heH, fun x hx ↦ ?_, apart_tup.mpr ?_⟩
    · obtain ⟨j, hj⟩ := (hÂA x).mp hx
      exact .inl (hAH j x hj)
    · intro i hi i' hi' hne
      obtain ⟨j, k, hk, rfl⟩ := hXi i hi
      obtain ⟨j', k', hk', rfl⟩ := hXi i' hi'
      rw [hX j k hk, hX j' k' hk']
      exact hsep j j' k hk k' hk' fun h' ↦ hne (by
        obtain ⟨h1, h2⟩ := Prod.mk.inj h'
        rw [h1, h2])
  refine ⟨X, Â, hX, hÔ, fun j ↦ ZFSet.pair (o j) (ρ' j), fun j ↦ ⟨(hz j).1, o j,
    (mem_of_lefts (hz j).2).1, ρ' j, (ZFSet.pair_mem_prod.mp (hF (hz j).1)).2, rfl, H, hH,
    _, tup_mem _ _, Â, hÂ, rfl, _, tup_mem _ _, (isPart_iff j.isLt (tup_mem _ _)).mpr rfl, by
      have hzX : tup.{u} m (fun i ↦ X (j * m + i)) = tup m (z j) := by
        refine ZFSet.ext fun y ↦ ?_
        simp only [tup, ZFSet.mem_pairSep]
        refine exists_congr fun i ↦ and_congr_right fun _ ↦ exists_congr fun k ↦
          and_congr_right fun _ ↦ and_congr_right fun _ ↦ exists_congr fun i ↦
            and_congr_right fun hi ↦ ?_
        rw [hX j i hi]
      rw [hzX]
      obtain ⟨d', hd', f', hf', hoj⟩ := hAo j
      exact ⟨(hz j).2, d', hd', f', hf', A j, hAf j, hoj, fun x hx ↦
        (hÂA x).mpr ⟨j, hx⟩⟩⟩, fun i j hij o₁ _ ρ₁ _ o₂ _ ρ₂ _ he₁ he₂ ↦ by
      obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp he₁
      obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp he₂
      exact hρf i j hij⟩

/-- Elements below an element of a finite set in the submodel are in the submodel. -/
theorem mem_of_below (hD : IsThinRelation V T R) (hK : Model V θ K) (hTK : T ∈ K) (hRK : R ∈ K)
    (hρ : ρ ∈ powersetIn V T) (hρK : ρ ∈ K) (hf : {x | x ∈ ρ}.Finite) (hx : x ∈ ρ)
    {y : ZFSet.{u}} (hy : y ∈ T) (hyx : ZFSet.pair y x ∈ R) : y ∈ K := by
  obtain ⟨hρV, hρT⟩ := (mem_powersetIn hD.mem).mp hρ
  have hxK := hK.countable_subset hρK
    (isCountableIn_of_isFiniteIn hρV (isFiniteIn_of_finite hρV hf)) hx
  exact hK.countable_subset (hK.sep hTK (PureDelta0.pair_mem 0 1 2) [x, R]
    (by simp [hxK, hRK]) fun _ _ ↦ Iff.rfl) (hD.below x (hρT hx))
      (ZFSet.mem_sep.mpr ⟨hy, hyx⟩)

/-- **Members with common points.** A wide family has a member such that the members which have a
common point with it, and whose finite sets are incomparable with that of the member, form a wide
family. -/
theorem exists_linked (hD : IsCopySystem V S T R) (hb : b ∈ aleph1In V)
    (hF : IsFamily V S T b (tup m w) F n) (hw : WideFam V F) :
    ∃ e ∈ F, WideFam V (ZFSet.sep (Linked V S T R b (tup m w) e) F) := by
  have ho := isOrdinal_aleph1In (M := V)
  have hvV := TransitiveModel.trans (natSeqs_mem (V := V)) (tup_mem m w)
  obtain ⟨Q, r, hQ, hr⟩ := hD.bound
  obtain ⟨e, he, -, hsp⟩ := exists_raises hD.nodes hb (n * r + 1)
  have hA := hD.approx he
  obtain ⟨l, hl, hbox⟩ := hD.exists_meets_code hb hF
  -- the triples with parts which fit below incomparable members
  obtain ⟨E, hE, hmE, B, hB, hEB⟩ := exists_choice_code hF.mem hA.obj_mem
    (P := PartFits V S T b m) (hD.definable_partFits hb m)
    (hD.definable_freeSnd hb hQ.rel_mem) (n * r + 1)
  obtain ⟨B', hB', hwc⟩ := hD.exists_wide_code hF.mem hF.sub hF.mem (hD.definable_linked hb hvV)
  obtain ⟨θ, K, hK, hlK⟩ := exists_model_list (V := V) ([e, E, B, B', R, T, Seqs, objects V S e,
    listing V S e, lefts V S e, rights V S e] ++ l) (by
      intro x hx
      rcases List.mem_append.mp hx with hx | hx
      · refine (?_ : ∀ x ∈ [e, E, B, B', R, T, Seqs, objects V S e, listing V S e, lefts V S e,
          rights V S e], x ∈ V) x hx
        clear hx
        simp [TransitiveModel.trans aleph1In_mem he, hE, hB, hB', hD.tree.rel_mem, hD.tree.mem,
          hA.label_mem, hA.obj_mem, hA.list_mem, hA.left_mem, hA.right_mem]
      · exact hl x hx)
  have hlK' : ∀ x ∈ l, x ∈ K := fun x hx ↦ hlK x (List.mem_append_right _ hx)
  replace hlK := fun x hx ↦ hlK x (List.mem_append_left _ hx)
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hlK
  obtain ⟨heK, hEK, hBK, hBK', hRK, hTK, h1, h2, h3, h4, h5⟩ := hlK
  -- a member avoiding the submodel
  obtain ⟨d, q, ρ, hc, hdK, hρK⟩ := hw K hK.elem.1 hK.elem.2.1
  obtain ⟨hcO, hρP⟩ := ZFSet.pair_mem_prod.mp (hF.sub hc)
  have hρT := ((mem_powersetIn hD.tree.mem).mp hρP).2
  obtain ⟨H, o, ρ', z, hH, hδH, hz, hρf, hsep⟩ := hD.exists_points hb hQ hF hK he heK hsp
    (hbox θ K hK hlK') hc hdK hρK
  obtain ⟨X, Â, hX, hÔ, hÔE⟩ := exists_long hF.sub hH ((ho.mem hH).isTransitive.mem_trans
    (mem_height heK he) hδH) (fun j ↦ ⟨(hz j).1, (hz j).2.2.1⟩) hρf hsep
  -- reflection to the submodel
  obtain ⟨y, hy⟩ := hD.nodes.exists_drop hH (.inl hδH) X
  obtain ⟨o', hoE, hoK, hoL⟩ := hA.reflect hK h1 h2 h3 h4 h5 hEK (fun o ho ↦ ((hmE o).mp ho).1)
    (hD.tight e he E hE fun o ho ↦ ((hmE o).mp ho).1) (tup_mem _ y)
      ⟨_, (hmE _).mpr ⟨hÔ, hÔE⟩, (tr_rights_tup hÔ).mpr ⟨hK.height_mem, .inl hδH, fun i _ ↦ hy i⟩⟩
  obtain ⟨c, ⟨hcF, hcfree⟩, hcK⟩ := hEB θ K hK hBK o' hoK hoE
  obtain ⟨d₁, m₁, r₁, a₁, rfl, hd₁, ha₁, -, had₁, -⟩ := exists_form ((hmE _).mp hoE).1
  obtain rfl := (length_eq ((hmE _).mp hoE).1).1 hoL
  obtain ⟨-, hd₁δ, hyr⟩ := (tr_lefts_tup ((hmE _).mp hoE).1).mp hoL
  choose hcF' o₂ ho₂ ρ₂ hρ₂ hco d₂ hd₂ f₂ hf₂ a₂ ha₂ hoo t ht hpart hfit using hcF
  -- each of the members in the submodel has a common point with the member outside
  have hpt j : Tr (lefts V S b) (o₂ j) H (tup m (z j)) := by
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp (hoo j)
    obtain ⟨h₂, h₃⟩ := ZFSet.pair_inj.mp h₂
    have hfit := hfit j
    have hpart := hpart j
    rw [← h₂] at hpart
    rw [(isPart_iff j.isLt (ht j)).mp hpart, ← h₁, ← h₃] at hfit
    refine hfit.lefts hH (.inl ((ho.mem hH).isTransitive.mem_trans hd₁δ hδH)) fun i hi x hx ↦ ?_
    have hlt : j * m + i < (n * r + 1) * m :=
      calc j * m + i < j * m + m := by omega
        _ = (j + 1) * m := by ring
        _ ≤ (n * r + 1) * m := Nat.mul_le_mul_right m j.isLt
    have hxδ : x ∈ Model.height V K := by
      rcases had₁ x hx with h' | rfl
      exacts [(ho.mem hK.height_mem).isTransitive.mem_trans h' hd₁δ, hd₁δ]
    rw [← hX j i hi]
    exact (hy _ x ((mem_finSets.mp ha₁).1 hx) (.inl hxδ)).trans (hyr _ hlt x hx)
  have hρ₂T j := ((mem_powersetIn hD.tree.mem).mp (hρ₂ j)).2
  have hbelow j x (hx : x ∈ ρ₂ j) y (hy : y ∈ ρ) : ZFSet.pair y x ∉ R := fun hyx ↦
    hρK y hy (mem_of_below hD.tree hK hTK hRK (hρ₂ j) (hK.unpair (hco j ▸ hcK j)).2
      (Set.finite_of_encard_le_coe (hF.card _ _ (hco j ▸ hcF' j))) hx (hρT hy) hyx)
  obtain ⟨j, hj⟩ := hr.exists_free_of_card hρT (hF.card _ _ hc) ρ₂ hρ₂T
    (fun i j hij ↦ hcfree i j hij _ (ho₂ i) _ (hρ₂ i) _ (ho₂ j) _ (hρ₂ j) (hco i) (hco j)) hbelow
  exact ⟨c j, hcF' j, hwc θ K hK hBK' (c j) (hcK j) (hcF' j) _ _ _ hc ⟨_, ho₂ j, _, hρ₂ j, hco j,
    _, hcO, _, hρP, rfl, ⟨H, hH, _, tup_mem _ _, (hz j).2.1, hpt j, (hz j).2.2.2⟩, hj⟩ hdK hρK⟩

end IsCopySystem

/-- The approximation system over `b` for the tree case. -/
theorem IsCopyData.approx (hD : IsCopyData V S T R) (hb : b ∈ aleph1In V) :
    IsApprox V Seqs (objects V S b) (listing V S b) (lefts V S b) (rights V S b) :=
  hD.system.approx hb

end TopologyByExample.Forcing.CompactLSpaces
