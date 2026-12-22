/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Reading
public import TopologyByExample.Forcing.PartitionTight.OneStep
import TopologyByExample.Forcing.PartitionTight.Quotient
import TopologyByExample.Forcing.PartitionTight.Switch
import TopologyByExample.Forcing.ProperModels.TraceReflect

/-!
# Forcings with fusion and forced tables

We consider forcings with a sequence of orders `≤ₙ` which allow fusion, such that every dense set
has a finite subset which is predense below some `q ≤ₙ p`. For a table `T` we consider the pairs of
a condition `q` and a node `u` such that `q` forces the tree of `T` to contain a node whose labels
are parts of the labels of `u`. If `T` is positive, then this new table is positive for each of the
orders `≤ₙ`, since finitely many labels are parts of one label.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionTight

open TransitiveModel PPointLimit CreatureQSet Encodable PartitionForcing
open ProperIteration (prod_mem_submodel)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {C Ω L K I T J S θ N p q r a : ZFSet.{u}} {u v w w₀ : Node} {n m : ℕ}

/-- The set `L` of pairs `(n, (q, p))` gives orders `q ≤ₙ p` on the conditions which allow fusion.
The set `K` of pairs `(t, (d, q))` gives a piece `d` of the condition `q` for indices `t` in `I`.
For every dense set some `q ≤ₙ p` has finitely many pieces in this set which are predense
below `q`. -/
structure Fusing (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V)
    (L K I : ZFSet.{u}) : Prop where
  mem : L ∈ V
  le : ∀ (n : ℕ) q p, ZFSet.pair (zfNat n) (ZFSet.pair q p) ∈ L → Q.Le q p
  refl : ∀ n : ℕ, ∀ p ∈ Q.P, ZFSet.pair (zfNat n) (ZFSet.pair p p) ∈ L
  trans : ∀ (n : ℕ) r q p, ZFSet.pair (zfNat n) (ZFSet.pair r q) ∈ L →
    ZFSet.pair (zfNat n) (ZFSet.pair q p) ∈ L → ZFSet.pair (zfNat n) (ZFSet.pair r p) ∈ L
  fuse : ∀ f ∈ V, ZFSet.IsFunc ZFSet.omega Q.P f → (∀ n : ℕ, ZFSet.pair (zfNat n)
    (ZFSet.pair (apply f (zfNat (n + 1))) (apply f (zfNat n))) ∈ L) →
      ∃ q ∈ Q.P, ∀ n : ℕ, ZFSet.pair (zfNat n) (ZFSet.pair q (apply f (zfNat n))) ∈ L
  fin : ∀ D ∈ V, D ⊆ Q.P → (∀ d ∈ D, ∀ r, Q.Le r d → r ∈ D) → ∀ p ∈ Q.P,
    (∀ r, Q.Le r p → ∃ d ∈ D, Q.Le d r) → ∀ n : ℕ, ∃ q,
      ZFSet.pair (zfNat n) (ZFSet.pair q p) ∈ L ∧ ∃ E : Set ZFSet.{u}, E.Finite ∧
        (∀ d ∈ E, d ∈ D ∧ ∃ t ∈ I, ZFSet.pair t (ZFSet.pair d q) ∈ K) ∧
          ∀ r, Q.Le r q → ∃ d ∈ E, ∃ r', Q.Le r' r ∧ Q.Le r' d
  func : ∀ t d d' q, ZFSet.pair t (ZFSet.pair d q) ∈ K → ZFSet.pair t (ZFSet.pair d' q) ∈ K →
    d = d'

/-- The order `≤ₙ` as a set of pairs. -/
def ord (Q : ForcingPoset V) (L : ZFSet.{u}) (n : ℕ) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ZFSet.pair (zfNat n) z ∈ L) Q.le

/-- The pairs in the order. -/
theorem Fusing.mem_ord (h : Fusing V Q L K I) :
    ZFSet.pair q p ∈ ord Q L n ↔ ZFSet.pair (zfNat n) (ZFSet.pair q p) ∈ L :=
  ZFSet.mem_sep.trans ⟨And.right, fun h' ↦ ⟨h.le n q p h', h'⟩⟩

/-- The orders are preorders. -/
theorem Fusing.preord (h : Fusing V Q L K I) (n : ℕ) : Preord Q.P (ord Q L n) :=
  ⟨fun p hp ↦ h.mem_ord.mpr (h.refl n p hp), fun a _ b _ c _ hab hbc ↦
    h.mem_ord.mpr (h.trans n a b c (h.mem_ord.mp hab) (h.mem_ord.mp hbc))⟩

/-- The orders refine the order of the forcing. -/
theorem ord_le (h : ZFSet.pair q p ∈ ord Q L n) : Q.Le q p := (ZFSet.mem_sep.mp h).1

/-- The orders belong to the submodel. -/
theorem ord_mem (A : ArithModel V θ N) (hl : Q.le ∈ N) (hL : L ∈ N) (n : ℕ) : ord Q L n ∈ N := by
  have hne := A.nonempty
  have hn : zfNat n ∈ N := A.nat n
  exact sep_mem_model A.model hl (by bdef hne)

private theorem fst_mem {a b : ZFSet.{u}} (h : ZFSet.pair a b ∈ V) : a ∈ V := by
  have h1 : ({a} : ZFSet.{u}) ∈ ZFSet.pair a b := by simp [ZFSet.pair]
  exact trans (trans h h1) (ZFSet.mem_singleton.mpr rfl)

/-- Nodes above `w₀` whose labels are parts of the labels of another node. -/
def below (w₀ : Node) : ZFSet.{u} := nodeRel fun v u ↦ w₀ <+: v ∧ Under w₀.length v u

private theorem ar_below {𝒩 : Set (Set ℕ)} (h𝒩 : ArithClosed 𝒩) (w₀ : Node) :
    Ar 𝒩 fun p : Node × Node ↦ w₀ <+: p.1 ∧ Under w₀.length p.1 p.2 := by
  refine .and h𝒩 (by arith h𝒩) (Ar.of_iff (R := fun p : Node × Node ↦ p.1.length = p.2.length ∧
    ∀ j x y, w₀.length ≤ j → p.1[j]? = some x → p.2[j]? = some y → Part x y) ?_ fun _ ↦ Iff.rfl)
  refine .and h𝒩 (by arith h𝒩) (.all h𝒩 (.all h𝒩 (.all h𝒩 (.imp h𝒩 (by arith h𝒩)
    (.imp h𝒩 (by arith h𝒩) (.imp h𝒩 (by arith h𝒩) ?_))))))
  exact (ar_part h𝒩).comp h𝒩 (f := fun q : (((Node × Node) × ℕ) × ℕ) × ℕ ↦ (q.1.2, q.2))
    (by arith h𝒩)

/-- The pairs of a condition `q` and a node `u` such that `q` forces the tree of `T` to contain a
node above `w₀` whose labels are parts of the labels of `u`. -/
def forced (Q : ForcingPoset V) (T : ZFSet.{u}) (w₀ : Node) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ q ∈ Q.P, ∃ u ∈ ZFSet.omega.{u}, z = ZFSet.pair q u ∧
    ∀ r ∈ Q.P, ZFSet.pair r q ∈ Q.le → ∃ r' ∈ Q.P, ZFSet.pair r' r ∈ Q.le ∧
      ∃ v ∈ ZFSet.omega.{u}, ZFSet.pair v u ∈ below w₀ ∧ ZFSet.pair r' v ∈ T)
    (ZFSet.prod Q.P ZFSet.omega)

/-- The pairs in the forced table. -/
theorem mem_forced : ZFSet.pair q (nd u) ∈ forced Q T w₀ ↔ q ∈ Q.P ∧
    ∀ r, Q.Le r q → ∃ r', Q.Le r' r ∧ ∃ v, w₀ <+: v ∧ Under w₀.length v u ∧
      ZFSet.pair r' (nd v) ∈ T := by
  rw [forced, ZFSet.mem_sep, ZFSet.pair_mem_prod, and_iff_left (nd_mem_omega u)]
  refine and_congr_right fun hq ↦ ?_
  constructor
  · rintro ⟨q', -, u', -, he, h⟩ r hr
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨r', -, hr', v, hv, h1, h2⟩ := h r hr.mem_left hr
    obtain ⟨v, rfl⟩ := exists_node.mp ⟨v, hv, rfl⟩
    obtain ⟨h3, h4⟩ := mem_nodeRel.mp h1
    exact ⟨r', hr', v, h3, h4, h2⟩
  · refine fun h ↦ ⟨q, hq, _, nd_mem_omega u, rfl, fun r _ hr ↦ ?_⟩
    obtain ⟨r', hr', v, h1, h2, h3⟩ := h r hr
    exact ⟨r', hr'.mem_left, hr', _, nd_mem_omega v, mem_nodeRel.mpr ⟨h1, h2⟩, h3⟩

/-- The forced table belongs to the submodel. -/
theorem forced_mem (A : ArithModel V θ N) (hP : Q.P ∈ N) (hl : Q.le ∈ N) (hT : T ∈ N) :
    forced Q T w₀ ∈ N := by
  have hne := A.nonempty
  have hω := A.omega
  have h1 : below w₀ ∈ N := A.nodeRel_mem (ar_below A.arithClosed w₀)
  exact sep_mem_model A.model (prod_mem_submodel A.model hP hω) (by bdef hne)

/-- The table is contained in the forced table. -/
theorem subset_forced (hT : PosTable C Ω Q.P Q.le T p w₀) (hr : Q.Le r p) (hw : w₀ <+: w)
    (h : ZFSet.pair r (nd w) ∈ T) : ZFSet.pair r (nd w) ∈ forced Q T w₀ :=
  mem_forced.mpr ⟨hr.mem_left, fun r' hr' ↦ ⟨r', .refl hr'.mem_left, w, hw, .refl _ w,
    hT.down r hr.mem_left r' hr'.mem_left w hr hr' h⟩⟩

/-- The table `J` is positive for each of the orders, below all conditions below `p`. -/
structure Strong (Q : ForcingPoset V) (C Ω L J p : ZFSet.{u}) (w₀ : Node) : Prop where
  down : ∀ r r' w, Q.Le r p → Q.Le r' r → ZFSet.pair r (nd w) ∈ J → ZFSet.pair r' (nd w) ∈ J
  closed : ∀ r w x, Q.Le r p → w₀ <+: w → ZFSet.pair r (nd (w ++ [x])) ∈ J →
    ZFSet.pair r (nd w) ∈ J
  ext : ∀ (m : ℕ) r w, Q.Le r p → w₀ <+: w → ZFSet.pair r (nd w) ∈ J → ∀ b ∈ Ω, ∀ k,
    ∃ r', ZFSet.pair (zfNat m) (ZFSet.pair r' r) ∈ L ∧ ∃ x, Good C b k x ∧
      ZFSet.pair r' (nd (w ++ [x])) ∈ J

/-- Tables which are positive for all orders are positive for one of them. -/
theorem Strong.posTable (hJ : Strong Q C Ω L J p w₀) (h : Fusing V Q L K I) (ha : Q.Le a p)
    (m : ℕ) : PosTable C Ω Q.P (ord Q L m) J a w₀ where
  down r _ r' _ w hr hr' := hJ.down r r' w ((ord_le hr).trans ha) (ord_le hr')
  closed r _ w x hr := hJ.closed r w x ((ord_le hr).trans ha)
  ext r _ w hr hw h1 b hb k := by
    obtain ⟨r', h2, h3⟩ := hJ.ext m r w ((ord_le hr).trans ha) hw h1 b hb k
    exact ⟨r', (h.le m r' r h2).mem_left, h.mem_ord.mpr h2, h3⟩

/-- The property passes to stronger conditions and longer nodes. -/
theorem Strong.mono (hJ : Strong Q C Ω L J p w₀) (ha : Q.Le a p) (hw : w₀ <+: w) :
    Strong Q C Ω L J a w where
  down r r' v hr := hJ.down r r' v (hr.trans ha)
  closed r v x hr hv := hJ.closed r v x (hr.trans ha) (hw.trans hv)
  ext m r v hr hv := hJ.ext m r v (hr.trans ha) (hw.trans hv)

/-- Joins of tables which are positive for all orders have the same property. -/
theorem strong_joined {s : Node} (h : Fusing V Q L K I) (hJ : Strong Q C Ω L J r w)
    (hS : Strong Q C Ω L S r []) : Strong Q C Ω L (joined Q.P Q.le J S r w s) r w := by
  have key (m : ℕ) {a : ZFSet.{u}} (ha : Q.Le a r) :=
    posTable_joined (r := a) (w := w) (s := s) (hJ.posTable h ha m) (hS.posTable h ha m)
      (h.preord m) (fun _ h ↦ h) ha.mem_left ha.mem_left ((h.preord m).refl a ha.mem_left)
      List.prefix_rfl List.nil_prefix
  have conv (m : ℕ) {a : ZFSet.{u}} {u : Node} (ha : Q.Le a r) :
      ZFSet.pair a (nd u) ∈ joined Q.P Q.le J S r w s ↔
        ZFSet.pair a (nd u) ∈ joined Q.P (ord Q L m) J S a w s := by
    rw [mem_joined, mem_joined, and_iff_right (show ZFSet.pair a r ∈ Q.le from ha),
      and_iff_right ((h.preord m).refl a ha.mem_left)]
  refine ⟨fun a a' u ha ha' h1 ↦ ?_, fun a u x ha hu h1 ↦ ?_, fun m a u ha hu h1 b hb k ↦ ?_⟩
  · obtain ⟨-, -, v, v', hm, h2, h3⟩ := mem_joined.mp h1
    exact mem_joined.mpr ⟨ha'.mem_left, ha'.trans ha, v, v', hm, hJ.down a a' v ha ha' h2,
      hS.down a a' v' ha ha' h3⟩
  · exact (conv 0 ha).mpr ((key 0 ha).closed a ha.mem_left u x ((h.preord 0).refl a ha.mem_left) hu
      ((conv 0 ha).mp h1))
  · obtain ⟨a', -, h2, x, hx, h3⟩ := (key m ha).ext a ha.mem_left u
      ((h.preord m).refl a ha.mem_left) hu ((conv m ha).mp h1) b hb k
    obtain ⟨h4, h5, h6⟩ := mem_joined.mp h3
    exact ⟨a', h.mem_ord.mp h2, x, hx, mem_joined.mpr ⟨h4, (ord_le h2).trans ha, h6⟩⟩

/-- **Forced tables** given by positive tables are positive for each of the orders. -/
theorem strong_forced (h : Fusing V Q L K I) (hst : stepSet C Ω ∈ V) (hTV : T ∈ V)
    (hT : PosTable C Ω Q.P Q.le T p w₀) : Strong Q C Ω L (forced Q T w₀) p w₀ := by
  refine ⟨fun r r' w hrp hle hr ↦ ?_, fun r w x hrp hw h1 ↦ ?_,
    fun m r w hrp hw h1 b hb k ↦ ?_⟩
  · obtain ⟨-, h1⟩ := mem_forced.mp hr
    exact mem_forced.mpr ⟨hle.mem_left, fun s hs ↦ h1 s (hs.trans hle)⟩
  · obtain ⟨-, h1⟩ := mem_forced.mp h1
    refine mem_forced.mpr ⟨hrp.mem_left, fun s hs ↦ ?_⟩
    obtain ⟨s', hs', v, hv, hvu, h2⟩ := h1 s hs
    obtain ⟨v, y, rfl⟩ : ∃ v' y, v = v' ++ [y] := by
      rcases List.eq_nil_or_concat' v with rfl | h
      · simpa using hvu.1
      · exact h
    have hu := hvu.of_append
    have hv' : w₀ <+: v := by
      refine (List.prefix_concat_iff.mp hv).resolve_left fun h ↦ ?_
      have h3 := hw.length_le
      have h4 := congrArg List.length h
      rw [List.length_append, hu.1] at h4
      simp at h4
      omega
    exact ⟨s', hs', v, hv', hu, hT.closed s' hs'.mem_left v y
      (hs'.trans (hs.trans hrp)) hv' h2⟩
  · obtain ⟨-, h1⟩ := mem_forced.mp h1
    have hr := hrp.mem_left
    -- The conditions which decide a node of the tree and a good extension of it.
    let D := ZFSet.sep (fun d ↦ ZFSet.pair d r ∈ Q.le ∧ ∃ v ∈ ZFSet.omega.{u},
      ZFSet.pair v (nd w) ∈ below w₀ ∧ ∃ u ∈ ZFSet.omega.{u},
        ZFSet.pair (ZFSet.pair b (zfNat k)) (ZFSet.pair v u) ∈ stepSet C Ω ∧ ZFSet.pair d u ∈ T) Q.P
    have hD : D ∈ V := by
      have hP := Q.P_mem
      have hl := Q.le_mem
      have hrV := trans hP hr
      have hwV : nd.{u} w ∈ V := nat_mem _
      have hkV : ZFSet.pair b (zfNat k) ∈ V := by
        obtain ⟨x, hx⟩ := exists_good C b k
        have h2 : ZFSet.pair (ZFSet.pair b (zfNat k)) (ZFSet.pair (nd w) (nd (w ++ [x]))) ∈
            stepSet C Ω := mem_stepSet.mpr ⟨hb, x, hx, rfl⟩
        exact fst_mem (trans hst h2)
      have h2 : below.{u} w₀ ∈ V := nodeRel_mem (ar_below (arithClosed_reals (V := V)) w₀)
      exact sep_mem_of_definable (by zfdef) hP
    have hDi {d : ZFSet.{u}} : d ∈ D ↔ Q.Le d r ∧ ∃ v x, w₀ <+: v ∧ Under w₀.length v w ∧
        Good C b k x ∧ ZFSet.pair d (nd (v ++ [x])) ∈ T := by
      rw [ZFSet.mem_sep]
      constructor
      · rintro ⟨-, hd, v, hv, h2, u, hu, h3, h4⟩
        obtain ⟨v, rfl⟩ := exists_node.mp ⟨v, hv, rfl⟩
        obtain ⟨u, rfl⟩ := exists_node.mp ⟨u, hu, rfl⟩
        obtain ⟨-, x, hx, rfl⟩ := mem_stepSet.mp h3
        exact ⟨hd, v, x, (mem_nodeRel.mp h2).1, (mem_nodeRel.mp h2).2, hx, h4⟩
      · rintro ⟨hd, v, x, h2, h3, hx, h4⟩
        exact ⟨hd.mem_left, hd, _, nd_mem_omega v, mem_nodeRel.mpr ⟨h2, h3⟩, _, nd_mem_omega _,
          mem_stepSet.mpr ⟨hb, x, hx, rfl⟩, h4⟩
    obtain ⟨q, hqr, E, hE, hED, hpre⟩ := h.fin D hD ZFSet.sep_subset (fun d hd s hs ↦ by
      obtain ⟨hdr, v, x, h2, h3, hx, h4⟩ := hDi.mp hd
      exact hDi.mpr ⟨hs.trans hdr, v, x, h2, h3, hx,
        hT.down d hdr.mem_left s hs.mem_left _ (hdr.trans hrp) hs h4⟩) r hr (fun s hs ↦ by
      obtain ⟨s', hs', v, h2, h3, h4⟩ := h1 s hs
      have hs'r := hs'.trans hs
      obtain ⟨d, hd, hds, x, hx, h5⟩ := hT.ext s' hs'.mem_left v (hs'r.trans hrp) h2 h4 b hb k
      have hds : Q.Le d s' := hds
      exact ⟨d, hDi.mpr ⟨hds.trans hs'r, v, x, h2, h3, hx, h5⟩, hds.trans hs'⟩) m
    -- One label which contains the labels chosen by the finitely many conditions.
    have hdata : ∀ d ∈ E, ∃ v x, w₀ <+: v ∧ Under w₀.length v w ∧ Good C b k x ∧
      ZFSet.pair d (nd (v ++ [x])) ∈ T := fun d hd ↦ (hDi.mp (hED d hd).1).2
    choose! f g hfg using hdata
    obtain ⟨y, hym, -, hys, hyp⟩ := exists_label k 0 (hE.toFinset.toList.map g) fun x hx ↦ by
      obtain ⟨d, hd, rfl⟩ := List.mem_map.mp hx
      exact (hfg d (by simpa using hd)).2.2.1.1
    refine ⟨q, hqr, y, ⟨hym, fun s hs ↦ ?_⟩,
      mem_forced.mpr ⟨(h.le m q r hqr).mem_left, fun s hs ↦ ?_⟩⟩
    · obtain ⟨x, hx, hs⟩ := hys s hs
      obtain ⟨d, hd, rfl⟩ := List.mem_map.mp hx
      exact (hfg d (by simpa using hd)).2.2.1.2 s hs
    · obtain ⟨d, hd, s', hs', hs'd⟩ := hpre s hs
      obtain ⟨h2, h3, -, h4⟩ := hfg d hd
      have hdr := (hDi.mp (hED d hd).1).1
      exact ⟨s', hs', _, h2.trans (List.prefix_append _ _), h3.append (hyp _
        (List.mem_map.mpr ⟨d, by simpa using hd, rfl⟩)), hT.down d hdr.mem_left s' hs'.mem_left _
          (hdr.trans hrp) hs'd h4⟩

/-- If a condition in the generic set forces a node, then the generic tree contains a node with
smaller labels. -/
theorem exists_mem_genTree {G : Set ZFSet.{u}} (hG : IsGeneric Q G) (hT : T ∈ V) (hq : q ∈ G)
    (h : ZFSet.pair q (nd u) ∈ forced Q T w₀) :
    ∃ v ∈ genTree G T, w₀ <+: v ∧ Under w₀.length v u := by
  have h2 : below.{u} w₀ ∈ V := nodeRel_mem (ar_below (arithClosed_reals (V := V)) w₀)
  have huV : nd.{u} u ∈ V := nat_mem _
  obtain ⟨-, h1⟩ := mem_forced.mp h
  obtain ⟨r, hr, ⟨v, hv, h3, h4⟩, -⟩ := hG.meets_definable_denseBelow hq
    (Q := fun r ↦ ∃ v ∈ ZFSet.omega.{u}, ZFSet.pair v (nd u) ∈ below w₀ ∧ ZFSet.pair r v ∈ T)
    (by zfdef) fun r hr hrq ↦ by
      obtain ⟨r', hr', v, h3, h4, h5⟩ := h1 r hrq
      exact ⟨r', hr'.mem_left, hr', _, nd_mem_omega v, mem_nodeRel.mpr ⟨h3, h4⟩, h5⟩
  obtain ⟨v, rfl⟩ := exists_node.mp ⟨v, hv, rfl⟩
  exact ⟨v, ⟨r, hr, h4⟩, mem_nodeRel.mp h3⟩

end TopologyByExample.Forcing.PartitionTight
