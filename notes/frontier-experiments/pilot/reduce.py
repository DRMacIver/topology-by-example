from pysat.solvers import Solver
def reduce(clauses):
 with Solver(name='g4') as s:
  for c in sorted(clauses,key=lambda x:(len(x),x)):
   if s.solve(assumptions=[-l for l in c]):
    yield c
    s.add_clause(c)
