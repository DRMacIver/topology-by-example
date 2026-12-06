/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch08

/-!
# Halbeisen 8.30: a countable model with many copies of each finite model

The statement asserts the existence of a model of the theory `T` on a countable domain with three
properties: each non-empty member of the set `K` of representatives occurs as infinitely many
substructures of the model, and every isomorphism between two finite substructures extends to an
automorphism of the model. The set `K` is a parameter satisfying `IsKRepresentatives`, as in the
book, where `K` is taken as given. The signature, the theory `T` and the representatives are the
glossary notions of `Halbeisen.Ch8`; a submodel is a Mathlib substructure, and "non-empty" means
that the domain of the finite model is non-empty. Each of the three clauses is a conjunct of one
existential statement, since the book asserts them of a single model.

Convention (not a degenerate-case hypothesis): `K` is a parameter with the predicate
`IsKRepresentatives K`, following the glossary's convention for the representatives.

The proof builds the model on the natural numbers, one point at a time. Each point is assigned a
rational key, which fixes its place in the ordering, and serves a request taken from a fixed
enumeration in which every request recurs infinitely often: a request names an interval of keys
and the tuples through the new point on which the relations `R_n` should hold. Since every request
is met by points beyond any bound, every one-point extension of a finite substructure is realised,
with the new point outside any given finite set. Induction on the number of missing points then
embeds every finite model of `T` over any partial embedding. This gives infinitely many copies of
each non-empty member of `K` (each new copy avoids the union of the earlier ones), and it makes the
model an extension pair with itself, so the back-and-forth theorem of Mathlib extends each
isomorphism of finite substructures to an automorphism. The book's construction instead runs
through a chain of finite models; the version here realises the same extension property directly.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open scoped Cardinal
open FirstOrder FirstOrder.Language FirstOrder.Language.Structure
open scoped FirstOrder
open Ch8


namespace I830

/-- A tuple of natural numbers with a marker `none` standing for a point still to be added. -/
private abbrev Tup : Type := Σ k : ℕ, Fin (k + 1) → Option ℕ

/-- A one-point extension request: an interval of rationals where the new point's key should lie,
and the marked tuples through the new point on which the relations `R_k` should hold. -/
private abbrev Req : Type := ℚ × ℚ × Finset Tup

private theorem exists_enum : ∃ f : ℕ → Req, Function.Surjective f := exists_surjective_nat _

/-- A fixed enumeration of all requests. -/
private noncomputable def enum : ℕ → Req := Classical.choose exists_enum

private theorem enum_surjective : Function.Surjective enum := Classical.choose_spec exists_enum

/-- The request served by the point `m`; every request is served by infinitely many points. -/
private noncomputable def req (m : ℕ) : Req := enum m.unpair.1

/-- The upper end of the interval, made larger than the lower end when necessary. -/
private def hiOf (lo hi : ℚ) : ℚ := if lo < hi then hi else lo + 1

private theorem lt_hiOf (lo hi : ℚ) : lo < hiOf lo hi := by
  unfold hiOf
  split_ifs with h
  · exact h
  · linarith

private theorem exists_fresh (lo hi : ℚ) (l : List ℚ) :
    ∃ q ∈ Set.Ioo lo (hiOf lo hi), q ∉ l.toFinset :=
  (Set.Ioo_infinite (lt_hiOf lo hi)).exists_notMem_finset _

/-- A rational in the interval requested by `m`, outside the list `l`. -/
private noncomputable def fresh (m : ℕ) (l : List ℚ) : ℚ :=
  Classical.choose (exists_fresh (req m).1 (req m).2.1 l)

private theorem fresh_spec (m : ℕ) (l : List ℚ) :
    fresh m l ∈ Set.Ioo (req m).1 (hiOf (req m).1 (req m).2.1) ∧ fresh m l ∉ l.toFinset :=
  Classical.choose_spec (exists_fresh (req m).1 (req m).2.1 l)

/-- The keys of the points below `n`. -/
private noncomputable def keys : ℕ → List ℚ
  | 0 => []
  | n + 1 => keys n ++ [fresh n (keys n)]

/-- The key of a point: its position in the rationals, which gives the ordering. -/
private noncomputable def key (n : ℕ) : ℚ := fresh n (keys n)

private theorem key_mem_keys {i : ℕ} : ∀ {n : ℕ}, i < n → key i ∈ keys n
  | 0, h => absurd h (Nat.not_lt_zero _)
  | n + 1, h => by
    rcases Nat.lt_succ_iff_lt_or_eq.1 h with h | rfl
    · exact List.mem_append_left _ (key_mem_keys h)
    · exact List.mem_append_right _ (List.mem_singleton_self _)

private theorem key_ne_of_lt {i j : ℕ} (h : i < j) : key i ≠ key j := by
  intro e
  have h1 := key_mem_keys h
  rw [e] at h1
  exact (fresh_spec j (keys j)).2 (List.mem_toFinset.2 h1)

private theorem key_injective : Function.Injective key := by
  intro i j e
  rcases lt_trichotomy i j with h | h | h
  · exact absurd e (key_ne_of_lt h)
  · exact h
  · exact absurd e.symm (key_ne_of_lt h)

private theorem key_mem_Ioo (m : ℕ) (h : (req m).1 < (req m).2.1) :
    (req m).1 < key m ∧ key m < (req m).2.1 := by
  have := (fresh_spec m (keys m)).1
  simp only [hiOf, h, ↓reduceIte] at this
  exact this

/-- The largest entry of a tuple. -/
private def top {k : ℕ} (z : Fin (k + 1) → ℕ) : ℕ := Finset.univ.sup z

/-- A tuple with its largest entry replaced by the marker `none`. -/
private def mark {k : ℕ} (z : Fin (k + 1) → ℕ) : Tup :=
  ⟨k, fun i => if z i = top z then none else some (z i)⟩

/-- The carrier of the model: the natural numbers. -/
private def LimM : Type := ℕ

private instance : Countable LimM := inferInstanceAs (Countable ℕ)

/-- The interpretation of the relation symbols on `LimM`. -/
private def limRel : ∀ {n : ℕ}, Rel n → (Fin n → ℕ) → Prop
  | _, Rel.lt, x => key (x 0) < key (x 1)
  | _, Rel.R _, z => Function.Injective z ∧ mark z ∈ (req (top z)).2.2

private instance limStr : signature.Structure LimM where
  funMap := fun f _ => Empty.elim f
  RelMap := fun r x => limRel r x

private theorem limM_model : LimM ⊨ theoryT := by
  rw [model_theoryT_iff]
  refine ⟨fun x => lt_irrefl (key x), fun x y z h1 h2 =>
    (lt_trans (h1 : key x < key y) (h2 : key y < key z) : key x < key z), fun x y => ?_,
    fun n z h => ?_⟩
  · rcases lt_trichotomy (key x) (key y) with h | h | h
    · exact Or.inl h
    · exact Or.inr (Or.inl (key_injective h))
    · exact Or.inr (Or.inr h)
  · intro l m hlm e
    exact hlm (h.1 e)

/-- The underlying natural number of a point of `LimM`. -/
private def nat (x : LimM) : ℕ := x

/-- The point of `LimM` with a given underlying natural number. -/
private def ofNat (m : ℕ) : LimM := m

/-- `g` is an embedding on the set `S`: injective there, and preserving and reflecting every
relation on tuples from `S`. -/
private def IsEmbOn {C : Type} [signature.Structure C] (S : Set C) (g : C → LimM) : Prop :=
  Set.InjOn g S ∧ ∀ {n : ℕ} (r : signature.Relations n) (x : Fin n → C), (∀ i, x i ∈ S) →
    (RelMap r (g ∘ x) ↔ RelMap r x)

private theorem exists_gap (Lo Hi : Finset ℚ) (h : ∀ a ∈ Lo, ∀ b ∈ Hi, a < b) :
    ∃ lo hi : ℚ, lo < hi ∧ (∀ a ∈ Lo, a ≤ lo) ∧ ∀ b ∈ Hi, hi ≤ b := by
  rcases Lo.eq_empty_or_nonempty with rfl | hL
  · rcases Hi.eq_empty_or_nonempty with rfl | hH
    · exact ⟨0, 1, by norm_num, by simp, by simp⟩
    · exact ⟨Hi.min' hH - 1, Hi.min' hH, by linarith, by simp, fun b hb => Hi.min'_le b hb⟩
  · rcases Hi.eq_empty_or_nonempty with rfl | hH
    · exact ⟨Lo.max' hL, Lo.max' hL + 1, by linarith, fun a ha => Lo.le_max' a ha, by simp⟩
    · exact ⟨Lo.max' hL, Hi.min' hH, h _ (Lo.max'_mem hL) _ (Hi.min'_mem hH),
        fun a ha => Lo.le_max' a ha, fun b hb => Hi.min'_le b hb⟩

private theorem fin_two_eq {α : Type} (x : Fin 2 → α) : x = ![x 0, x 1] := by
  funext i
  fin_cases i <;> rfl

open Classical in
/-- The one-point extension property of `LimM`: an embedding of part of a finite model of `T`
extends to one more point, whose image avoids a given finite set. -/
private theorem one_point {C : Type} [signature.Structure C] [Finite C] (hC : C ⊨ theoryT)
    (S : Set C) (c : C) (hc : c ∉ S) (g : C → LimM) (hg : IsEmbOn S g) (F : Finset ℕ) :
    ∃ m : ℕ, m ∉ F ∧ IsEmbOn (insert c S) (Function.update g c (ofNat m)) := by
  let _ := Fintype.ofFinite C
  obtain ⟨hirr, htr, htot, hdist⟩ := (model_theoryT_iff C).1 hC
  have hSc : ∀ x ∈ S, x ≠ c := fun x hx e => hc (e ▸ hx)
  obtain ⟨b, hb⟩ := (Set.finite_range (fun x => nat (g x))).bddAbove
  set N0 : ℕ := b + F.sup id + 1 with hN0
  have hgN : ∀ x, nat (g x) < N0 := fun x => by
    have : nat (g x) ≤ b := hb ⟨x, rfl⟩
    omega
  have hFN : ∀ y ∈ F, y < N0 := fun y hy => by
    have : y ≤ F.sup id := Finset.le_sup (f := id) hy
    omega
  -- the gap in the ordering where the new point goes
  set Lo : Finset ℚ :=
    (Finset.univ.filter (fun x => x ∈ S ∧ RelMap ltSym ![x, c])).image (fun x => key (g x))
    with hLo
  set Hi : Finset ℚ :=
    (Finset.univ.filter (fun x => x ∈ S ∧ RelMap ltSym ![c, x])).image (fun x => key (g x))
    with hHi
  have hpair : ∀ x y, x ∈ S → y ∈ S → (RelMap ltSym ![x, y] ↔ key (g x) < key (g y)) :=
    fun x y hx hy => (hg.2 ltSym ![x, y] (by intro i; fin_cases i <;> simpa)).symm
  have hLH : ∀ a ∈ Lo, ∀ b ∈ Hi, a < b := by
    simp only [hLo, hHi, Finset.mem_image, Finset.mem_filter, Finset.mem_univ, true_and]
    rintro _ ⟨x, ⟨hxS, hxc⟩, rfl⟩ _ ⟨y, ⟨hyS, hcy⟩, rfl⟩
    exact (hpair x y hxS hyS).1 (htr x c y hxc hcy)
  obtain ⟨lo, hi, hlohi, hLo', hHi'⟩ := exists_gap Lo Hi hLH
  -- the marked tuples through the new point on which a relation should hold
  set Dset : Set Tup := {t | ∃ (k : ℕ) (z : Fin (k + 1) → C), (∀ i, z i ∈ insert c S) ∧
    RelMap (rSym k) z ∧ t = ⟨k, fun i => if z i = c then none else some (nat (g (z i)))⟩}
    with hDset
  have hDfin : Dset.Finite := by
    let φ : (Σ k : Fin (Fintype.card C), Fin (k.1 + 1) → C) → Tup :=
      fun p => ⟨p.1.1, fun i => if p.2 i = c then none else some (nat (g (p.2 i)))⟩
    refine (Set.finite_range φ).subset ?_
    rintro _ ⟨k, z, -, hR, rfl⟩
    have hinj : Function.Injective z := fun i j e => by
      by_contra hne
      exact hdist k z hR i j hne e
    have hk : k < Fintype.card C := by
      have := Fintype.card_le_of_injective z hinj
      simp only [Fintype.card_fin] at this
      omega
    exact ⟨⟨⟨k, hk⟩, z⟩, rfl⟩
  obtain ⟨c0, hc0⟩ := enum_surjective (lo, hi, hDfin.toFinset)
  set m : ℕ := Nat.pair c0 N0 with hm
  have hreq : req m = (lo, hi, hDfin.toFinset) := by
    simp only [req, hm, Nat.unpair_pair, hc0]
  have hmN : N0 ≤ m := Nat.right_le_pair _ _
  have hmg : ∀ x, g x ≠ ofNat m := fun x e => by
    have := hgN x
    have e' : nat (g x) = m := e
    omega
  have hkey := key_mem_Ioo m (by rw [hreq]; exact hlohi)
  rw [hreq] at hkey
  obtain ⟨hklo, hkhi⟩ := hkey
  refine ⟨m, fun hmF => by have := hFN m hmF; omega, ?_⟩
  set g' := Function.update g c (ofNat m) with hg'
  have g'c : g' c = ofNat m := Function.update_self _ _ _
  have g'x : ∀ x, x ≠ c → g' x = g x := fun x hx => Function.update_of_ne hx _ _
  have hbelow : ∀ y ∈ S, (RelMap ltSym ![y, c] ↔ key (g y) < key m) := by
    intro y hy
    constructor
    · intro h
      have : key (g y) ∈ Lo :=
        Finset.mem_image.2 ⟨y, Finset.mem_filter.2 ⟨Finset.mem_univ _, hy, h⟩, rfl⟩
      exact lt_of_le_of_lt (hLo' _ this) hklo
    · intro h
      rcases htot y c with h' | h' | h'
      · exact h'
      · exact absurd h' (hSc y hy)
      · have : key (g y) ∈ Hi :=
          Finset.mem_image.2 ⟨y, Finset.mem_filter.2 ⟨Finset.mem_univ _, hy, h'⟩, rfl⟩
        have := hHi' _ this
        linarith
  have habove : ∀ y ∈ S, (RelMap ltSym ![c, y] ↔ key m < key (g y)) := by
    intro y hy
    constructor
    · intro h
      have : key (g y) ∈ Hi :=
        Finset.mem_image.2 ⟨y, Finset.mem_filter.2 ⟨Finset.mem_univ _, hy, h⟩, rfl⟩
      exact lt_of_lt_of_le hkhi (hHi' _ this)
    · intro h
      rcases htot y c with h' | h' | h'
      · have : key (g y) ∈ Lo :=
          Finset.mem_image.2 ⟨y, Finset.mem_filter.2 ⟨Finset.mem_univ _, hy, h'⟩, rfl⟩
        have := hLo' _ this
        linarith
      · exact absurd h' (hSc y hy)
      · exact h'
  have hinj' : Set.InjOn g' (insert c S) := by
    rintro x hx y hy e
    rcases hx with rfl | hx <;> rcases hy with rfl | hy
    · rfl
    · rw [g'c, g'x y (hSc y hy)] at e
      exact absurd e.symm (hmg y)
    · rw [g'c, g'x x (hSc x hx)] at e
      exact absurd e (hmg x)
    · rw [g'x x (hSc x hx), g'x y (hSc y hy)] at e
      exact hg.1 hx hy e
  refine ⟨hinj', ?_⟩
  intro n r x hx
  cases r with
  | lt =>
    have hx2 := fin_two_eq x
    have ha := hx 0
    have hb' := hx 1
    rw [hx2]
    generalize x 0 = a at ha ⊢
    generalize x 1 = b' at hb' ⊢
    change key (g' a) < key (g' b') ↔ RelMap ltSym ![a, b']
    rcases ha with rfl | ha <;> rcases hb' with rfl | hb'
    · rw [g'c]
      exact ⟨fun h => absurd h (lt_irrefl _), fun h => absurd h (hirr _)⟩
    · rw [g'c, g'x b' (hSc b' hb')]
      exact (habove b' hb').symm
    · rw [g'c, g'x a (hSc a ha)]
      exact (hbelow a ha).symm
    · rw [g'x a (hSc a ha), g'x b' (hSc b' hb')]
      exact (hpair a b' ha hb').symm
  | R k =>
    by_cases hcz : ∃ i, x i = c
    · obtain ⟨i0, hi0⟩ := hcz
      have hval : ∀ i, nat (g' (x i)) ≤ m := fun i => by
        by_cases hxi : x i = c
        · rw [hxi, g'c]
          exact le_rfl
        · rw [g'x _ hxi]
          exact (hgN _).le.trans hmN
      have htop : top (k := k) (fun i => nat (g' (x i))) = m := by
        apply le_antisymm (Finset.sup_le fun i _ => hval i)
        have := Finset.le_sup (f := fun i => nat (g' (x i))) (Finset.mem_univ i0)
        simp only [hi0, g'c] at this
        exact this
      have hmark : mark (k := k) (fun i => nat (g' (x i))) =
          ⟨k, fun i => if x i = c then none else some (nat (g (x i)))⟩ := by
        unfold mark
        rw [htop]
        congr 1
        funext i
        beta_reduce
        by_cases hxi : x i = c
        · have hn : nat (g' c) = m := by rw [g'c]; rfl
          simp [hxi, hn]
        · have hx' : nat (g' (x i)) = nat (g (x i)) := by rw [g'x _ hxi]
          have hne : nat (g (x i)) ≠ m := hmg (x i)
          simp [hxi, hx', hne]
      change Function.Injective (fun i => nat (g' (x i))) ∧
          mark (k := k) (fun i => nat (g' (x i))) ∈
            (req (top (k := k) (fun i => nat (g' (x i))))).2.2 ↔ RelMap (rSym k) x
      rw [hmark, htop, hreq]
      simp only [Set.Finite.mem_toFinset]
      constructor
      · rintro ⟨-, k', z', hz'S, hz'R, heq⟩
        obtain ⟨rfl, heq2⟩ := Sigma.mk.inj_iff.1 heq
        have heq3 := eq_of_heq heq2
        have hzz : z' = x := funext fun i => by
          have hi := congrFun heq3 i
          by_cases hxi : x i = c <;> by_cases hzi : z' i = c
          · rw [hxi, hzi]
          · simp [hxi, hzi] at hi
          · simp [hxi, hzi] at hi
          · simp only [hxi, hzi, ↓reduceIte, Option.some.injEq] at hi
            exact hg.1 ((Set.mem_insert_iff.1 (hz'S i)).resolve_left hzi)
              ((Set.mem_insert_iff.1 (hx i)).resolve_left hxi) hi.symm
        rw [← hzz]
        exact hz'R
      · intro hR
        refine ⟨fun i j e => ?_, k, x, hx, hR, rfl⟩
        have e' : g' (x i) = g' (x j) := e
        have := hinj' (hx i) (hx j) e'
        by_contra hne
        exact hdist k x hR i j hne this
    · simp only [not_exists] at hcz
      have hxS : ∀ i, x i ∈ S := fun i => (Set.mem_insert_iff.1 (hx i)).resolve_left (hcz i)
      have hcomp : g' ∘ x = g ∘ x := funext fun i => g'x _ (hcz i)
      rw [hcomp]
      exact hg.2 (rSym k) x hxS

open Classical in
/-- Every partial embedding of a finite model of `T` into `LimM` extends to a full embedding,
with the new points sent outside a given finite set. -/
private theorem extend_aux {C : Type} [signature.Structure C] [Finite C] (hC : C ⊨ theoryT)
    (F : Finset ℕ) : ∀ (n : ℕ) (S : Set C) (g : C → LimM), Sᶜ.ncard = n → IsEmbOn S g →
    ∃ h : C → LimM, IsEmbOn Set.univ h ∧ (∀ x ∈ S, h x = g x) ∧ ∀ x ∉ S, nat (h x) ∉ F := by
  intro n
  induction n with
  | zero =>
    intro S g hn hg
    have h0 : Sᶜ = ∅ := (Set.ncard_eq_zero (Set.toFinite _)).1 hn
    have hS : S = Set.univ := by simpa using h0
    subst hS
    exact ⟨g, hg, fun _ _ => rfl, fun x hx => absurd (Set.mem_univ x) hx⟩
  | succ n ih =>
    intro S g hn hg
    obtain ⟨c, hc⟩ := Set.nonempty_of_ncard_ne_zero (by omega : Sᶜ.ncard ≠ 0)
    obtain ⟨m, hmF, hm⟩ := one_point hC S c hc g hg F
    have hcompl : (insert c S)ᶜ = Sᶜ \ {c} := by
      ext x
      simp only [Set.mem_compl_iff, Set.mem_insert_iff, Set.mem_sdiff, Set.mem_singleton_iff]
      tauto
    have hn' : (insert c S)ᶜ.ncard = n := by
      rw [hcompl, Set.ncard_sdiff_singleton_of_mem hc]
      omega
    obtain ⟨h, hh, hagree, hout⟩ := ih _ _ hn' hm
    refine ⟨h, hh, fun x hx => ?_, fun x hx => ?_⟩
    · rw [hagree x (Set.mem_insert_of_mem _ hx), Function.update_of_ne (fun e : x = c => hc (e ▸ hx))]
    · by_cases hxc : x = c
      · subst hxc
        rw [hagree x (Set.mem_insert _ _), Function.update_self]
        exact hmF
      · exact hout x (fun h' => (Set.mem_insert_iff.1 h').elim hxc hx)

/-- An embedding built from a map that is an embedding on the whole domain. -/
private def toEmb {C : Type} [signature.Structure C] (h : C → LimM) (hh : IsEmbOn Set.univ h) :
    C ↪[signature] LimM where
  toFun := h
  inj' := fun a b e => hh.1 (Set.mem_univ a) (Set.mem_univ b) e
  map_fun' := fun f => Empty.elim f
  map_rel' := fun r x => hh.2 r x (fun _ => Set.mem_univ _)

private theorem toEmb_apply {C : Type} [signature.Structure C] (h : C → LimM)
    (hh : IsEmbOn Set.univ h) (x : C) : toEmb h hh x = h x := rfl

/-- Every finite model of `T` embeds into `LimM` away from a given finite set. -/
private theorem exists_emb_avoid {C : Type} [signature.Structure C] [Finite C]
    (hC : C ⊨ theoryT) (F : Finset ℕ) : ∃ e : C ↪[signature] LimM, ∀ x, nat (e x) ∉ F := by
  have hg : IsEmbOn (∅ : Set C) (fun _ => ((0 : ℕ) : LimM)) := by
    refine ⟨Set.injOn_empty _, fun r x hx => ?_⟩
    cases r <;> exact absurd (hx 0) (Set.notMem_empty _)
  obtain ⟨h, hh, -, hout⟩ := extend_aux hC F _ ∅ _ rfl hg
  exact ⟨toEmb h hh, fun x => hout x (Set.notMem_empty x)⟩

/-- A structure embedding into a model of `T` is itself a model of `T`. -/
private theorem model_of_emb {C M : Type} [signature.Structure C] [signature.Structure M]
    (e : C ↪[signature] M) (hM : M ⊨ theoryT) : C ⊨ theoryT := by
  rw [model_theoryT_iff] at hM ⊢
  obtain ⟨h1, h2, h3, h4⟩ := hM
  have hcomp : ∀ a b : C, (e ∘ ![a, b]) = ![e a, e b] := fun a b => by
    funext i
    fin_cases i <;> rfl
  have key2 : ∀ a b : C, RelMap ltSym ![a, b] ↔ RelMap ltSym ![e a, e b] := fun a b => by
    rw [← hcomp, e.map_rel]
  refine ⟨fun x h => h1 (e x) ((key2 x x).1 h), fun x y z hxy hyz =>
    (key2 x z).2 (h2 _ _ _ ((key2 x y).1 hxy) ((key2 y z).1 hyz)), fun x y => ?_,
    fun n z hz l m hlm hzz => h4 n (e ∘ z) ((e.map_rel _ z).2 hz) l m hlm (by simp [hzz])⟩
  rcases h3 (e x) (e y) with h | h | h
  · exact Or.inl ((key2 x y).2 h)
  · exact Or.inr (Or.inl (e.injective h))
  · exact Or.inr (Or.inr ((key2 y x).2 h))

/-- `LimM` and itself form an extension pair, so back-and-forth applies. -/
private theorem limM_extensionPair : signature.IsExtensionPair LimM LimM := by
  classical
  rintro ⟨f, f_FG⟩ m
  let S : signature.Substructure LimM := f.dom ⊔ Substructure.closure signature {m}
  have S_FG : S.FG := f_FG.sup (Substructure.fg_closure_singleton _)
  have : Finite S := S_FG.finite
  have hmS : m ∈ S := (le_sup_right : _ ≤ S) (Substructure.subset_closure (Set.mem_singleton m))
  have hS : S ⊨ theoryT := model_of_emb S.subtype limM_model
  let D : Set S := {x | (x : LimM) ∈ f.dom}
  let g : S → LimM := fun x =>
    if hx : (x : LimM) ∈ f.dom then (f.toEquiv ⟨x, hx⟩ : LimM) else x
  have hg : IsEmbOn D g := by
    refine ⟨fun x hx y hy e => ?_, fun r x hx => ?_⟩
    · have hx' : (x : LimM) ∈ f.dom := hx
      have hy' : (y : LimM) ∈ f.dom := hy
      have e' : (f.toEquiv ⟨x, hx'⟩ : LimM) = f.toEquiv ⟨y, hy'⟩ := by
        simpa only [g, dite_eq_left hx', dite_eq_left hy'] using e
      have := f.toEquiv.injective (Subtype.ext e')
      exact Subtype.ext (Subtype.mk.inj this)
    · let x' : Fin _ → f.dom := fun i => ⟨x i, hx i⟩
      have hgx : g ∘ x = fun i => ((f.toEquiv (x' i) : f.cod) : LimM) :=
        funext fun i => dite_eq_left (hx i)
      rw [hgx]
      exact f.toEquiv.map_rel r x'
  obtain ⟨h, hh, hagree, -⟩ := extend_aux hS ∅ _ D g rfl hg
  let e := toEmb h hh
  have he : ∀ x : f.dom, e ⟨x, (le_sup_left : f.dom ≤ S) x.2⟩ = (f.toEquiv x : LimM) := by
    intro x
    rw [toEmb_apply, hagree _ x.2]
    exact dite_eq_left x.2
  refine ⟨⟨⟨S, e.toHom.range, e.equivRange⟩, S_FG⟩, hmS, ?_⟩
  show f ≤ ⟨S, e.toHom.range, e.equivRange⟩
  have hcod : f.cod ≤ e.toHom.range := by
    intro y hy
    refine ⟨⟨_, (le_sup_left : f.dom ≤ S) (f.toEquiv.symm ⟨y, hy⟩).2⟩, ?_⟩
    change e _ = y
    rw [he]
    simp
  rw [PartialEquiv.le_iff]
  refine ⟨le_sup_left, hcod, fun x => Subtype.ext ?_⟩
  rw [Substructure.coe_inclusion]
  change (f.toEquiv x : LimM) = (e.equivRange _ : LimM)
  rw [Embedding.equivRange_apply]
  exact (he x).symm

end I830

open I830 in
/-- Halbeisen 8.30. There is a model of the theory `T` whose domain is countably infinite, in
which every non-empty member of `K` is realised by infinitely many substructures, and in which
every isomorphism between two finite substructures extends to an automorphism. -/
theorem exists_countable_model_infinitely_many_copies_and_extending_automorphisms
    (K : Set FiniteModel) (hK : IsKRepresentatives K) :
    ∃ (M : Type) (_ : signature.Structure M), M ⊨ theoryT ∧ Cardinal.mk M = Cardinal.aleph0 ∧
      (∀ N ∈ K, N.dom.Nonempty →
        Set.Infinite {S : signature.Substructure M | Nonempty (S ≃[signature] N)}) ∧
      (∀ (A B : signature.Substructure M), Finite A → Finite B → ∀ f : A ≃[signature] B,
        ∃ g : M ≃[signature] M, ∀ x : A, g (x : M) = ((f x : B) : M)) := by
  refine ⟨LimM, limStr, limM_model, Cardinal.mk_nat, ?_, ?_⟩
  · intro N hNK hNne hfin
    have hN : N ⊨ theoryT := hK.1 hNK
    have hU : (⋃ S ∈ {S : signature.Substructure LimM | Nonempty (S ≃[signature] N)},
        (S : Set LimM)).Finite := by
      refine hfin.biUnion fun S hS => ?_
      obtain ⟨e⟩ := hS
      have : Finite S := Finite.of_equiv _ e.symm.toEquiv
      exact Set.toFinite _
    obtain ⟨e, he⟩ := exists_emb_avoid hN hU.toFinset
    obtain ⟨p, hp⟩ := hNne
    apply he ⟨p, hp⟩
    have hmem : (e ⟨p, hp⟩ : LimM) ∈ hU.toFinset := by
      rw [Set.Finite.mem_toFinset]
      exact Set.mem_biUnion (x := e.toHom.range) ⟨e.equivRange.symm⟩ ⟨⟨p, hp⟩, rfl⟩
    exact hmem
  · intro A B hA hB f
    have hAfg : A.FG := Substructure.fg_iff_finite.2 hA
    obtain ⟨g, hg⟩ := equiv_between_cg cg_of_countable cg_of_countable
      ⟨⟨A, B, f⟩, hAfg⟩ limM_extensionPair limM_extensionPair
    refine ⟨g, fun x => ?_⟩
    obtain ⟨hd, hc, heq⟩ := PartialEquiv.le_iff.1 hg
    have := congrArg Subtype.val (heq x)
    exact this.symm

end Halbeisen
